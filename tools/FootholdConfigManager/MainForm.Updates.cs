using System.Diagnostics;

namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    private const string DownloadsAndUpdatesCaption = "Downloads & Updates";
    private Button? _updatesButton;
    private Panel? _updatesPanel;
    private TableLayoutPanel? _updatesContent;
    private Font? _updatesHeadingFont, _updatesSectionFont;
    private Label? _updatesManagerDetail, _updatesFootholdTitle, _updatesFootholdDetail, _updatesStatus;
    private readonly ManagerLanguageBindings _missionLanguage = new();
    private Button? _updatesManagerAction, _updatesSkip, _updatesReleaseAction, _updatesDismiss, _updatesCheck;
    private CheckBox? _updatesAutomatic;
    private Button? _updatesDownloadAction;
    private readonly CancellationTokenSource _updatesLifetime = new();
    private GitHubUpdateChecker? _updateChecker;
    private UpdateCheckResult? _updatesResult;
    private Task? _updatesStartupTask;
    private bool _updatesBusy, _updatesRendering, _updatesInstalling, _updatesDisposed, _updatesPreparingReveal;
    private string? _updatesError;
    private MissionConfigHeaderInput[] _missionConfigHeaderInputs = [];
    private IReadOnlyList<MissionConfigHeaderFact> _missionConfigHeaderFacts = [];
    private long _missionConfigHeaderGeneration;

    private MissionConfigHeaderInput[] CaptureMissionConfigHeaderInputs()
    {
        IReadOnlyList<ServerProfileSettings> profiles = _settings.ServerProfiles.Count == 0
            ? new[] { GetMissionDownloadFallback() } : _settings.ServerProfiles;
        return profiles.Where(profile => profile.ConfigPath.Length > 0).Select(profile =>
        {
            var current = _document is not null && PathsEqual(profile.ConfigPath, _document.Path);
            return new MissionConfigHeaderInput(profile.Id, profile.Name, profile.ConfigPath, current,
                current ? _document!.MissionReleaseTag : null);
        }).ToArray();
    }
    private void ReconcileMissionConfigHeaderInputs(bool refreshPresentation = true)
    {
        var inputs = CaptureMissionConfigHeaderInputs();
        if (_missionConfigHeaderInputs.SequenceEqual(inputs)) return;
        var previous = _missionConfigHeaderInputs;
        _missionConfigHeaderInputs = inputs;
        _missionConfigHeaderGeneration++;
        _missionConfigHeaderFacts = _missionConfigHeaderFacts.Where(fact => inputs.Any(input =>
            input.Id == fact.Id && PathsEqual(input.ConfigPath,fact.ConfigPath)
            && previous.Any(old => old.Id == input.Id && PathsEqual(old.ConfigPath,input.ConfigPath)
                && old.IsCurrent == input.IsCurrent && old.CurrentReleaseTag == input.CurrentReleaseTag))).ToArray();
        if (refreshPresentation) RefreshUpdatesPresentation();
    }
    private void InvalidateMissionConfigHeaders(IEnumerable<string> paths)
    {
        var changed = paths.ToArray();
        _missionConfigHeaderGeneration++;
        _missionConfigHeaderFacts = _missionConfigHeaderFacts.Where(fact => !changed.Any(path => PathsEqual(path,fact.ConfigPath))).ToArray();
    }
    private static string MissionFilesScanStatus(string groupId, MissionFilesPreparation? preparation)
    {
        if (preparation is null) return ManagerLocalization.Translate("Missions not scanned");
        var rows = preparation.Rows.Where(row => row.GroupId == groupId).ToArray();
        var status = ManagerLocalization.Translate("Last scan: {0} MIZs, {1} compatible",
            rows.Length, rows.Count(row => row.State == FileUpdateInspectionState.Compatible));
        var group = preparation.Groups.FirstOrDefault(group => group.Id == groupId);
        if (group is not null && group.Status != "No MIZ files" && !group.Status.EndsWith(" MIZ files", StringComparison.Ordinal))
            status += " · " + group.Status;
        return status;
    }
    private async Task ReadMissionConfigHeadersAsync(UpdateCheckResult result, CancellationToken token)
    {
        ReconcileMissionConfigHeaderInputs();
        var generation = _missionConfigHeaderGeneration;
        var inputs = _missionConfigHeaderInputs;
        if (!result.FilesEnvelopeAvailable || result.FilesEnvelope.Data is not { } envelope) return;
        var facts = await Task.Run(() => MissionConfigHeaders.Read(inputs,envelope.SupportedReleaseTags,token),token);
        if (IsDisposed || Disposing || generation != _missionConfigHeaderGeneration
            || !inputs.SequenceEqual(CaptureMissionConfigHeaderInputs())) return;
        _missionConfigHeaderFacts = facts;
    }

    private ManagerUpdateNoticeForm? _managerUpdateNotice;
    private Form? _managerNoticeModal;
    private Version? _managerNoticePendingVersion;
    private readonly HashSet<Version> _announcedManagerVersions = new();

    internal Task BeginUpdateChecksAsync() => _updatesStartupTask ??= BeginUpdateChecksCoreAsync();

    private async Task BeginUpdateChecksCoreAsync()
    {
        await Task.Yield(); // Even a warm cache is presented after the interactive startup handoff.
        if (IsDisposed || Disposing) return;
        Activated += OnManagerNoticeReadinessChanged;
        Deactivate += OnManagerNoticeReadinessChanged;
        EnabledChanged += OnManagerNoticeReadinessChanged;
        VisibleChanged += OnManagerNoticeReadinessChanged;
        Resize += OnManagerNoticeReadinessChanged;
        FontChanged += OnManagerNoticeAppearanceChanged;
        BackColorChanged += OnManagerNoticeAppearanceChanged;
        var token = _updatesLifetime.Token;
        try
        {
            _updateChecker ??= new GitHubUpdateChecker(ManagerBuildInfo.ReleaseVersion);
            PresentUpdateResult(await _updateChecker.BeginInteractiveLaunchAsync(token));
            if (!IsDisposed && !Disposing && _updatesResult?.AutomaticChecksEnabled == true)
                await CheckForUpdatesAsync(force: true);
            BeginSilentMissionScan();
        }
        catch (OperationCanceledException) when (token.IsCancellationRequested) { }
        catch (Exception error) { if (!IsDisposed && !Disposing) { _updatesError = error.Message; RefreshUpdatesPresentation(); } }
    }

    private async Task CheckForUpdatesAsync(bool force)
    {
        if (_updateChecker is null || IsDisposed || Disposing) return;
        var token = _updatesLifetime.Token;
        _updatesBusy = true;
        _updatesError = null;
        RefreshMissionDownloadSelection();
        if (_missionFilesPanel is not null) RefreshMissionFilesSelection();
        RefreshUpdatesPresentation();
        UpdateCheckResult? completed = null;
        try
        {
            var result = await _updateChecker.CheckAsync(force, token);
            result = (await _updateChecker.GetCurrentAsync(token)) with { ManagerCheckedThisOperation = result.ManagerCheckedThisOperation };
            completed = result;
            if (!IsDisposed && !Disposing && result.AutomaticChecksEnabled && result.ManagerUpdateAvailable &&
                result.ManagerCheckedThisOperation && result.Manager.Status == UpdateFeedStatus.Fresh)
                _managerNoticePendingVersion = result.Manager.Data!.Version;
        }
        catch (OperationCanceledException) when (token.IsCancellationRequested) { }
        catch (Exception error) { if (!IsDisposed && !Disposing) _updatesError = error.Message; }
        finally
        {
            if (!IsDisposed && !Disposing)
            {
                _updatesBusy = false;
                if (completed is not null) PresentUpdateResult(completed);
                else RefreshUpdatesPresentation();
                RefreshMissionDownloadSelection();
                if (_missionFilesPanel is not null) RefreshMissionFilesSelection();
            }
        }
    }

    private void PresentUpdateResult(UpdateCheckResult result)
    {
        if (IsDisposed || Disposing) return;
        if (_updatesResult?.ImportedFootholdVersion is { } imported &&
            (result.ImportedFootholdVersion is not { } incoming || incoming < imported))
            result = result with { State = result.State with { HighestImportedFootholdTag = _updatesResult.State.HighestImportedFootholdTag }, PersistenceError = _updatesResult.PersistenceError };
        _updatesResult = result;
        if (_updateChecker?.CachedWeaponCatalog is { } catalog) RefreshWarehouseWeaponCatalog(catalog);
        RefreshUpdatesPresentation();
    }

    private async Task RunUpdateActionAsync(Func<GitHubUpdateChecker, CancellationToken, Task<UpdateCheckResult>> action)
    {
        if (_updateChecker is null || IsDisposed || Disposing) return;
        var token = _updatesLifetime.Token;
        try { var result = await action(_updateChecker, token); _updatesError = null; PresentUpdateResult(result); }
        catch (OperationCanceledException) when (token.IsCancellationRequested) { }
        catch (Exception error) { if (!IsDisposed && !Disposing) { _updatesError = error.Message; RefreshUpdatesPresentation(); } }
    }

    private void RecordImportedMissionRelease(ConfigDocument source)
    {
        if (source.MissionReleaseTag is not { } tag) return;
        _updateChecker ??= new GitHubUpdateChecker(ManagerBuildInfo.ReleaseVersion);
        try
        {
            // Synchronous import/install paths share this already-loaded source and one atomic history write.
            PresentUpdateResult(_updateChecker.RecordImportedFootholdAsync(tag, _updatesLifetime.Token).GetAwaiter().GetResult());
        }
        catch (OperationCanceledException) when (_updatesLifetime.IsCancellationRequested) { }
        catch (Exception error) { _updatesError = error.Message; RefreshUpdatesPresentation(); }
    }
    private async void ShowUpdatesPanel()
    {
        if (_mainSplit is null) return;
        if (_updatesPanel is { Visible: true })
        {
            LeaveUpdatesPanel();
            return;
        }
        var weather = _weatherWindow is { Visible: true } visibleWeather ? visibleWeather : null;
        if (weather is not null && !weather.SaveBeforeLeaving()) return;
        if (_updatesPanel is null) BuildUpdatesPanel();
        ReconcileMissionConfigHeaderInputs(refreshPresentation: false);
        PrepareUpdatesReveal();
        _updatesPanel!.Visible = true;
        _updatesPanel.BringToFront();
        if (weather is not null) ShowConfigWorkspace(presentImmediately: false);
        _updatesPanel.SelectNextControl(null, true, true, true, true);
        await BeginUpdateChecksAsync();
        if (IsDisposed || Disposing || _updatesPanel is not { Visible: true } || _updatesContent is not { Visible: true }
            || _missionDownloadBusy || _configLoadingOperation || _updatesInstalling || _updatesBusy
            || _updatesResult is not { FilesEnvelopeAvailable: true } || !_settings.AutomaticMissionScan
            || (CaptureMissionRoots(scanSourcesOnly: true).Length == 0 && CaptureMissionFilesExternalPaths().Length == 0)) return;
        _missionDownloadJob = OpenMissionFilesAsync(showUpdater: false);
        await _missionDownloadJob;
    }

    private void PrepareUpdatesReveal()
    {
        _updatesPreparingReveal = true;
        try { RefreshUpdatesPresentation(); }
        finally { _updatesPreparingReveal = false; }
    }

    private void LeaveUpdatesPanel()
    {
        _missionReleaseRefreshContext = null;
        _updatesPanel!.Visible = false;
    }

    private void BuildUpdatesPanel()
    {
        EnsureMissionDownloadLifetime();
        _updatesPanel = new Panel { Name = "UpdatesPanel", Dock = DockStyle.Fill, AutoScroll = true, BackColor = MainBackground, Visible = false };
        _updatesPanel.SizeChanged += (_, _) => LayoutUpdatesPanel();
        _updatesPanel.VisibleChanged += (_, _) =>
        {
            // Back and a click on the current category both uncover the prepared Config.
            if (!_updatesPanel.Visible && _formHost.Visible && !_deferCategoryPresentation &&
                _renderedCategoryName is { } category && category == GetSelectedCategoryName() &&
                _preparedUnviewedCategories.Contains(category))
                CompleteCategoryPresentation(category);
        };
        _mainSplit!.Panel2.Controls.Add(_updatesPanel);
        MissionFilesOpenRequested += () => _missionDownloadJob = OpenMissionFilesAsync();
        BuildMissionFilesUpdatesView(() => MissionFilesOpenRequested?.Invoke(), async () =>
        {
            if (_updatesResult?.Foothold.Data is { AssetMetadataLoaded: true, Assets.Count: > 0 } release)
                await OpenMissionDownloadsAsync(release);
        }, () => _ = OpenFootholdReleaseAsync(), LeaveUpdatesPanel, () => _ = CheckForUpdatesAsync(force: true));
        _updatesContent = _missionFilesUpdatesView!;
        _updatesContent.AutoSize = false;
        _updatesContent.Dock = DockStyle.None;
        _updatesContent.VisibleChanged += (_, _) => { if (_updatesContent.Visible) LayoutUpdatesPanel(); };
        _updatesPanel.Controls.Add(_updatesContent);
        _updatesManagerDetail = _missionFilesManagerText;
        _updatesFootholdTitle = _missionFilesReleaseTitle;
        _updatesFootholdDetail = _missionFilesReleaseDetail;
        _updatesManagerAction = MissionFilesButton("FilesUpdatesManagerAction", AppMode.IsExportedUserBuild
            ? ManagerLocalization.Translate("Update Manager") : ManagerLocalization.Translate("View download"), () => _ = UpdateManagerFromNoticeAsync());
        ((PreviewButton)_updatesManagerAction).AccentOutline = true;
        _updatesSkip = LocalizedMissionFilesButton("FilesUpdatesSkip", "Skip this version", () =>
        {
            if (_updatesResult?.Manager.Data is { } displayed)
                _ = RunUpdateActionAsync((checker, token) => checker.SkipManagerAsync(displayed.Version, token));
        });
        _missionFilesManagerActions!.Controls.AddRange([_updatesManagerAction, _updatesSkip]);
        _updatesDismiss = LocalizedMissionFilesButton("FilesUpdatesDismiss", "Dismiss this release", () =>
        {
            if (_updatesResult?.Foothold.Data is { } displayed)
                _ = RunUpdateActionAsync((checker, token) => checker.AcknowledgeFootholdAsync(displayed.Id, displayed.Tag, token));
        });
        _missionFilesReleaseActions!.Controls.Add(_updatesDismiss);
        _updatesReleaseAction = EnumerateChildControls<Button>(_updatesContent).Single(button => button.Name == "FilesUpdatesNotes");
        _updatesDownloadAction = EnumerateChildControls<Button>(_updatesContent).Single(button => button.Name == "FilesUpdatesDownload");
        _updatesDownloadAction.Name = "DownloadMissionsAction";
        ((PreviewButton)_updatesDownloadAction).AccentOutline = true;
        _updatesAutomatic = EnumerateChildControls<CheckBox>(_updatesContent).Single(check => check.Name == "FilesUpdatesAutomatic");
        _updatesAutomatic.CheckedChanged += (_, _) =>
        {
            if (_updatesRendering) return;
            var enabled = _updatesAutomatic.Checked;
            _ = RunUpdateActionAsync((checker, token) => checker.SetAutomaticChecksAsync(enabled, token));
        };
        _updatesCheck = EnumerateChildControls<Button>(_updatesContent).Single(button => button.Name == "FilesUpdatesCheck");
        _updatesStatus = MissionFilesLabel("");
        AddMissionFilesControl(_updatesContent, _updatesStatus);
        LayoutUpdatesPanel();
    }

    private void LayoutUpdatesPanel(bool sizeView = true)
    {
        if (_updatesPanel is null || _updatesContent is null) return;
        var oldHeading = _updatesHeadingFont;
        var oldSection = _updatesSectionFont;
        var changedFont = _updatesHeadingFont is null || Math.Abs(_updatesHeadingFont.Size - Font.Size * 1.55F) > 0.01F;
        if (changedFont)
        {
            _updatesHeadingFont = new Font(Font.FontFamily, Font.Size * 1.55F, FontStyle.Bold);
            _updatesSectionFont = new Font(Font, FontStyle.Bold);
        }
        // The retained Task1 component owns its cached presentation fonts.
        if (changedFont) { LayoutMissionDownloads(); oldHeading?.Dispose(); oldSection?.Dispose(); }
        if (!_updatesPreparingReveal && (!_updatesPanel.Visible || !_updatesContent.Visible)) return;
        // Reserve the scrollbar gutter, so expanding sources cannot change the page width.
        _updatesContent.Width = Math.Max(1, _updatesPanel.Width - SystemInformation.VerticalScrollBarWidth);
        _updatesContent.Padding = new Padding(Zoomed(24));
        var contentWidth = _updatesContent.Width - _updatesContent.Padding.Horizontal;
        var width = Math.Max(1, contentWidth - Zoomed(18));
        foreach (var label in EnumerateChildControls<Label>(_updatesContent))
            if (!_missionFilesUpdateOptions!.Contains(label)) label.MaximumSize = new Size(width, 0);
        foreach (var action in _updatesContent.Controls.OfType<FlowLayoutPanel>()) action.MaximumSize = new Size(width, 0);
        SizeMissionUpdateOptions(contentWidth);
        if (sizeView) SizeMissionFilesUpdatesView();
    }

    private void RefreshUpdatesButtonPresentation(UpdateCheckResult? result)
    {
        var managerNotice = result?.ManagerUpdateAvailable == true;
        var compatibleMissionNotice = result is { FilesEnvelopeAvailable: true, FootholdReleaseAcknowledged: false }
            && _missionFilesPresentedPreparation?.Rows.Any(row => row.State == FileUpdateInspectionState.Compatible) == true
            && HasCurrentMissionFilesPreparation(result, CaptureMissionRoots(scanSourcesOnly: true), CaptureMissionFilesExternalPaths());
        var missionNotice = result?.FootholdUpdateAvailable == true || compatibleMissionNotice;
        if (_updatesDismiss is { } dismiss) dismiss.Visible = missionNotice;
        var hasNotice = managerNotice || missionNotice;
        var caption = managerNotice && missionNotice ? ManagerLocalization.Translate("New updates available")
            : managerNotice ? ManagerLocalization.Translate("Manager update available")
            : compatibleMissionNotice ? ManagerLocalization.Translate("Mission update available")
            : missionNotice ? ManagerLocalization.Translate("New mission release")
            : ManagerLocalization.Translate("Downloads & Updates");
        if (_updatesButton is PreviewButton updateButton)
        {
            var badgeCaption = ManagerLocalization.Translate("NEW");
            var changed = updateButton.Text != caption || updateButton.HasUpdateNotice != hasNotice
                || updateButton.UpdateBadgeCaption != badgeCaption;
            updateButton.HasUpdateNotice = hasNotice;
            updateButton.UpdateBadgeCaption = badgeCaption;
            updateButton.Text = caption;
            updateButton.AccessibleName = caption;
            if (changed)
            {
                SizeTopToolbarButton(updateButton, 60, updateButton.Height);
                LayoutPreviewHeader();
                updateButton.Update(); // Flush the invalidation raised by the text/notice change without waiting for hover.
            }
        }
    }

    private T BindMissionText<T>(T control, string english) where T : Control
    {
        if (english.Length != 0) _missionLanguage.Bind(text => control.Text = text, english);
        return control;
    }

    private void RefreshDownloadsAndUpdatesLanguage()
    {
        _missionLanguage.Refresh();
        _missionFilesUpdatesAppearance = null;
        _missionFilesUpdatesRowMeasurements = null;
        _missionMapProgressContext = null;
        _missionDownloadAppearance = null;
        _missionFilesAppearance = null;
        foreach (var item in _missionFilesUpdateInstanceRows.Values)
            if (item.Row.ColumnCount > 2 && item.Row.GetControlFromPosition(2, 0) is Button remove)
                remove.Text = ManagerLocalization.Translate("Remove");
        RefreshUpdatesPresentation();
        if (_missionDownloadsPanel is not null)
        {
            RefreshMissionDownloadCollisionChoices();
            if (_missionDownloadRelease is { } release)
                _missionDownloadSubtitle!.Text = ManagerLocalization.Translate("Full mission download • Foothold {0}", release.Tag.TrimStart('v', 'V'));
            foreach (var check in _missionAssetChecks.Values.OfType<MissionMapCheckBox>())
                check.Eras = MissionAssetCaption((MissionReleaseAsset)check.Tag!).Eras;
            foreach (var choice in _missionProfileChoices)
            {
                choice.Parent!.Controls.OfType<Label>().Single().Text = choice.SelectedItem is WeatherNamedProfile profile
                    ? MissionProfileSummary(profile) : ManagerLocalization.Translate("Choose a saved profile.");
                choice.Parent.Controls.OfType<Button>().Single().AccessibleName = ManagerLocalization.Translate("Remove profile");
            }
            RefreshMissionWarehouseLanguage();
            _missionZipToggle!.Text = _missionZipNames!.Visible ? ManagerLocalization.Translate("▾ Hide release ZIP filenames")
                : ManagerLocalization.Translate("▸ Show release ZIP filenames");
            _missionDownloadResultsToggle!.Text = _missionDownloadResultDetails!.Visible ? ManagerLocalization.Translate("Hide installed files")
                : ManagerLocalization.Translate("Show installed files");
            RefreshCustomMissionOutputControls(retainResultSummary: true);
            if (_missionDownloadsPanel.Visible) LayoutMissionDownloads();
        }
        if (_missionFilesPanel is not null)
        {
            if (_missionDownloadsPanel is null) RefreshCustomMissionOutputControls(retainResultSummary: true);
            if (_missionFilesPreparedRelease is { } release) PresentMissionFilesRelease(release.Tag.TrimStart('v', 'V'));
            _missionFilesDetailsToggle!.Text = _missionFilesDetails!.Visible
                ? ManagerLocalization.Translate("Hide details") : ManagerLocalization.Translate("Show details");
            foreach (var (path, row) in _missionFileRows)
                row.Status.Text = MissionFilesRowStatus(_missionFilesState.Candidates[path]);
            RefreshMissionFilesSelection();
            if (_missionFilesPanel.Visible) LayoutMissionFiles(force: true);
        }
        if (_managerUpdateNotice is { IsDisposed: false } notice) LayoutManagerUpdateNotice(notice);
    }

    private void RefreshUpdatesPresentation()
    {
        if (IsDisposed || Disposing) return;
        if (_updateChecker is { } checker && _updatesResult is { } retained) _updatesResult = checker.AgeSnapshot(retained);
        var result = _updatesResult;
        RefreshUpdatesButtonPresentation(result);
        RefreshManagerUpdateNotice();
        RefreshMissionReleaseActions();
        if (_updatesPanel is null || _updatesContent is null
            || !_updatesPreparingReveal && (!_updatesPanel.Visible || !_updatesContent.Visible)) return;
        UpdateMissionFilesUpdatesLayout(() => {
        PresentMissionScanPreferences();
        var release = result?.Foothold.Data;
        RefreshManualDownloadPresentation(result?.Manual.Data);
        if (result is null)
        {
            _missionFilesUpdatesDetails!.Visible = true;
            _missionFilesUpdateOptions!.Visible = false;
            _missionFilesPreservationCallout!.Visible = false;
            _missionFilesUpdatesCheckMissions!.Enabled = _missionFilesUpdatesOpen!.Enabled = false;
            _missionFilesUpdatesAddFolder!.Enabled = _missionFilesUpdatesAddMiz!.Enabled = _missionFilesUpdatesAutoScan!.Enabled;
            _updatesStatus!.Text = _updatesError ?? (_updatesBusy ? ManagerLocalization.Translate("Checking GitHub…")
                : ManagerLocalization.Translate("Loading saved update information…"));
            _updatesManagerAction!.Visible = _updatesSkip!.Visible = _updatesReleaseAction!.Visible = false;
            _missionFilesDownloadsSection!.Visible = false;
            _updatesDownloadAction!.Visible = false;
            _updatesAutomatic!.Enabled = false;
            PresentMissionFilesUpdates(new(false, ManagerLocalization.Translate("Update information has not been checked yet."),
                ManagerLocalization.Translate("Foothold mission releases"), false, []));
            LayoutUpdatesPanel(sizeView: false);
            return;
        }
        _updatesAutomatic!.Enabled = true;
        _updatesRendering = true;
        try
        {
            var manager = result.Manager.Data;
            var managerVersion = manager?.Version.ToString(manager.Version.Revision == 0 ? 3 : 4);
            _updatesManagerDetail!.Text = FeedDetail(result.Manager, manager is null
                ? ManagerLocalization.Translate("No published Manager version was found.")
                : ManagerLocalization.Translate("Running {0} · GitHub {1}", ManagerBuildInfo.VersionText, managerVersion));
            _updatesManagerAction!.Text = AppMode.IsExportedUserBuild ? ManagerLocalization.Translate("Update Manager") : ManagerLocalization.Translate("View download");
            _updatesManagerAction.Visible = result.ManagerUpdateDownloadAvailable;
            _updatesSkip!.Visible = result.ManagerUpdateAvailable;
            _updatesManagerAction.Enabled = !_updatesInstalling && !_missionDownloadBusy;
            _updatesSkip.Enabled = !_updatesInstalling;
            _updatesFootholdTitle!.Text = release is null ? ManagerLocalization.Translate("Foothold mission releases")
                : result.FootholdUpdateAvailable ? ManagerLocalization.Translate("{0} is available", release.Title) : release.Title;
            _updatesFootholdDetail!.Text = FeedDetail(result.Foothold, release is null ? ManagerLocalization.Translate("No release information is available.")
                : result.FootholdUpdateAvailable ? ManagerLocalization.Translate("View the release notes and download the maps you use.")
                : result.ImportedFootholdVersion is null && !result.FootholdReleaseAcknowledged ? ManagerLocalization.Translate("No mission version has been recorded yet. You can view the latest release here.")
                : result.FootholdReleaseImported ? ManagerLocalization.Translate("This release has already been imported. All map downloads remain available on GitHub.")
                : ManagerLocalization.Translate("You have already seen this release. All map downloads remain available on GitHub."));
            if (result.FilesEnvelope.Error is { } filesError)
                _updatesFootholdDetail.Text = ManagerLocalization.Translate("{0} Files-only update check: {1}", _updatesFootholdDetail.Text, filesError);
            else if (release?.FilesEnvelopeAsset is not null && result.FilesEnvelope.Status != UpdateFeedStatus.Fresh)
                _updatesFootholdDetail.Text = ManagerLocalization.Translate("{0} Files-only: {1}", _updatesFootholdDetail.Text,
                    FeedDetail(result.FilesEnvelope, ManagerLocalization.Translate("Ready to check mission files.")));
            _updatesDownloadAction!.Visible = release is not null;
            _missionFilesDownloadsSection!.Visible = release is not null;
            _updatesDownloadAction.Enabled = release is { AssetMetadataLoaded: true, Assets.Count: > 0 } && !_missionDownloadBusy && !_updatesInstalling;
            var downloadCaption = release?.AssetMetadataLoaded == false
                ? ManagerLocalization.Translate("Check again to load maps") : ManagerLocalization.Translate("Download missions");
            if (_updatesDownloadAction.Text != downloadCaption)
            {
                _updatesDownloadAction.Text = downloadCaption;
                _missionFilesUpdatesAppearance = null;
            }
            _updatesReleaseAction!.Visible = release is not null;
            _updatesAutomatic!.Checked = result.AutomaticChecksEnabled;
            _updatesCheck!.Enabled = !_updatesBusy && !_updatesInstalling;
            _updatesStatus!.Text = _updatesInstalling ? ManagerLocalization.Translate("Preparing the Manager update…")
                : _updatesBusy ? ManagerLocalization.Translate("Checking GitHub…")
                : _updatesError ?? result.PersistenceError ?? (result.AutomaticChecksEnabled
                    ? ManagerLocalization.Translate("Checks GitHub for Manager and mission releases on startup. Check again refreshes both.")
                    : ManagerLocalization.Translate("Startup release checks are off. Check again checks Manager and mission releases."));
            var managerText = _updatesBusy ? ManagerLocalization.Translate("Checking GitHub…")
                : result.Manager.Status == UpdateFeedStatus.Fresh && manager is not null && result.ManagerUpdateDownloadAvailable
                    ? result.ManagerUpdateAvailable ? ManagerLocalization.Translate("Manager {0} is available", managerVersion)
                        : ManagerLocalization.Translate("Manager {0} · reminder skipped", managerVersion)
                    : _updatesManagerDetail.Text;
            RefreshMissionScanPresentation(result, !_updatesBusy && result.ManagerVerifiedCurrent, managerText);

        }
        finally { _updatesRendering = false; }
        LayoutUpdatesPanel(sizeView: false);
        });
    }

    private void RefreshMissionScanPresentation(UpdateCheckResult result, bool managerVerifiedCurrent, string managerText)
    {
        var filesAvailable = result.FilesEnvelopeAvailable;
        var roots = CaptureMissionRoots(scanSourcesOnly: true);
        var externalPaths = CaptureMissionFilesExternalPaths();
        var preparation = HasCurrentMissionFilesPreparation(result, roots, externalPaths) ? _missionFilesPresentedPreparation : null;
        var compatibleCount = preparation?.Rows.Count(row => row.State == FileUpdateInspectionState.Compatible) ?? 0;
        var installedCount = preparation?.Rows.Count(row => row.IsCurrentVersion) ?? 0;
        var sourceRows = roots.Where(root => !_settings.MissionScanCustomSourcesOnly && !root.Id.StartsWith("source-folder:", StringComparison.Ordinal))
            .Select(root => (root.Id, root.Name, MissionFilesScanStatus(root.Id, preparation))).ToList();
        foreach (var folder in _missionSourceFolders)
        {
            var id = "source-folder:" + folder.ToUpperInvariant();
            var scannedId = roots.FirstOrDefault(root => PathsEqual(root.MissionsDirectory, folder))?.Id ?? id;
            sourceRows.Add((id, folder, MissionFilesScanStatus(scannedId, preparation)));
        }
        foreach (var path in externalPaths)
        {
            var original = MissionFileUpdateService.OriginalFor(path);
            sourceRows.Add(("source-file:" + path.ToUpperInvariant(), path, preparation is null ? ManagerLocalization.Translate("Missions not scanned")
                : preparation.Rows.FirstOrDefault(row => PathsEqual(row.Path, path)
                    || PathsEqual(row.Path, original)) is { } row ? MissionFilesRowStatus(row)
                : _settings.PreferDcsServerBotOriginals && preparation.Rows.Any(item =>
                    item.Path.EndsWith(".miz.orig", StringComparison.OrdinalIgnoreCase)
                    && PathsEqual(Path.GetDirectoryName(item.Path)!, Path.GetDirectoryName(original)!))
                    ? ManagerLocalization.Translate("Skipped by ORIG-only scan")
                    : ManagerLocalization.Translate("Not found in last scan")));
        }
        _missionFilesUpdatesDetails!.Visible = true;
        _missionFilesUpdatesScanStatus!.Text = preparation is null
            ? roots.Length == 0 && externalPaths.Length == 0 ? ManagerLocalization.Translate("No mission folders found. Add a mission folder to check.")
                : ManagerLocalization.Translate("Choose Scan now to check your sources.")
            : compatibleCount == 0 ? installedCount > 0 ? ManagerLocalization.Translate("{0} currently installed; no older missions need updating.", installedCount)
                : ManagerLocalization.Translate("No compatible missions found in the folders checked.")
            : compatibleCount == 1 ? ManagerLocalization.Translate("1 compatible mission found")
                : ManagerLocalization.Translate("{0} compatible missions found", compatibleCount);
        if (!string.IsNullOrEmpty(_missionUnresolvedFolders)) _missionFilesUpdatesScanStatus.Text += Environment.NewLine + _missionUnresolvedFolders;
        _missionFilesPreservationCallout!.Visible = filesAvailable;
        var downloadsAvailable = result.Foothold.Data is not null;
        _missionFilesUpdateOptions!.Visible = filesAvailable || downloadsAvailable;
        _missionFilesUpdateDivider!.Visible = filesAvailable && downloadsAvailable;
        var canOpenFiles = filesAvailable && MissionFilesOpenRequested is not null
            && !_updatesBusy && !_missionDownloadBusy && !_updatesInstalling && !_configLoadingOperation;
        _missionFilesUpdatesOpen!.Visible = true;
        _missionFilesUpdatesOpen.Enabled = canOpenFiles && preparation is not null
            && (preparation.Rows.Count > 0 || preparation.Groups.Any(group => group.HasDcsServerBotFolder));
        ((PreviewButton)_missionFilesUpdatesOpen).AccentOutline = compatibleCount > 0;
        _missionFilesUpdatesAddFolder!.Enabled = _missionFilesUpdatesAddMiz!.Enabled = _missionFilesUpdatesAutoScan!.Enabled;
        _missionFilesUpdatesCheckMissions!.Enabled = canOpenFiles && (roots.Length > 0 || externalPaths.Length > 0);
        PresentMissionFilesUpdates(new(managerVerifiedCurrent, managerText, _updatesFootholdTitle!.Text, compatibleCount > 0,
            sourceRows.ToArray()));
    }

    private static string MissionFilesStateCaption(FileUpdateInspectionState state) => state switch
    {
        FileUpdateInspectionState.Checking => ManagerLocalization.Translate("Checking"),
        FileUpdateInspectionState.Compatible => ManagerLocalization.Translate("Compatible"),
        FileUpdateInspectionState.Incompatible => ManagerLocalization.Translate("Incompatible"),
        FileUpdateInspectionState.Unknown => ManagerLocalization.Translate("Unknown"),
        FileUpdateInspectionState.Error => ManagerLocalization.Translate("Error"),
        FileUpdateInspectionState.Stale => ManagerLocalization.Translate("Stale"),
        FileUpdateInspectionState.Updated => ManagerLocalization.Translate("Updated"),
        _ => state.ToString()
    };

    private static string FeedDetail<T>(UpdateFeedResult<T> feed, string good) where T : class => feed.Status switch
    {
        UpdateFeedStatus.Unknown => feed.Error ?? ManagerLocalization.Translate("Not checked yet."),
        UpdateFeedStatus.Stale => ManagerLocalization.Translate("Saved information · {0}", feed.Error ?? ManagerLocalization.Translate("Could not refresh this check.")),
        UpdateFeedStatus.Backoff => ManagerLocalization.Translate("Check paused until {0}. {1}", feed.RetryAfterUtc?.ToLocalTime().ToString("g"),
            feed.Error ?? ManagerLocalization.Translate("Saved information is shown.")),
        _ => good
    };

    private static void OpenUpdatePage(string address)
    {
        if (!Uri.TryCreate(address, UriKind.Absolute, out var uri) || uri.Scheme != Uri.UriSchemeHttps ||
            uri.Host != "github.com" || !uri.AbsolutePath.StartsWith("/leka1986/Lekas-Foothold/", StringComparison.OrdinalIgnoreCase))
            throw new InvalidDataException(ManagerLocalization.Translate("The GitHub update link is not valid."));
        Process.Start(new ProcessStartInfo(uri.AbsoluteUri) { UseShellExecute = true });
    }

    private Task OpenFootholdReleaseAsync() => _updatesResult?.Foothold.Data is { } release
        ? OpenFootholdReleaseAsync(release) : Task.CompletedTask;

    private async Task OpenFootholdReleaseAsync(FootholdReleaseInfo release)
    {
        try { OpenUpdatePage(release.HtmlUrl); await RunUpdateActionAsync((checker, token) => checker.AcknowledgeFootholdAsync(release.Id, release.Tag, token)); }
        catch (Exception error) { if (!IsDisposed && !Disposing) { _updatesError = error.Message; RefreshUpdatesPresentation(); } }
    }

    private async Task UpdateManagerFromNoticeAsync()
    {
        if (_updatesResult is not { ManagerUpdateDownloadAvailable: true } result
            || result.Manager.Data is not { } manager || _updatesInstalling || _missionDownloadBusy) return;
        try
        {
            if (!AppMode.IsExportedUserBuild) { OpenUpdatePage(manager.HtmlUrl); return; }
            if (MessageBox.Show(this, ManagerLocalization.Translate(
                    "Download and install Manager {0}? The Manager will save your changes, close and restart using the new versioned filename. Matching shortcuts will be updated.",
                    manager.Version.ToString(manager.Version.Revision == 0 ? 3 : 4)),
                ManagerLocalization.Translate("Update Manager"), MessageBoxButtons.OKCancel, MessageBoxIcon.Information) != DialogResult.OK) return;
            _updatesInstalling = true;
            _updatesError = null;
            RefreshUpdatesPresentation();
            var token = _updatesLifetime.Token;
            using var prepared = await ManagerSelfUpdater.PrepareAsync(new ManagerSelfUpdateCandidate(manager.Name, manager.Version.ToString(4), manager.Sha, manager.Size), token);
            if (IsDisposed || Disposing) return;
            HideCurrentGridSelectionHighlights(); // Reuse Save's active table-edit commit contract.
            if (HasChanges() && MessageBox.Show(this, ManagerLocalization.Translate("Save the current configuration before updating the Manager?"), ManagerLocalization.Translate("Update Manager"),
                    MessageBoxButtons.OKCancel, MessageBoxIcon.Question) != DialogResult.OK) return;
            if (_document is not null) SaveConfig();
            if (!_lastConfigSaveSucceeded && _document is not null || HasChanges()) { _updatesError = ManagerLocalization.Translate("The configuration or its preset was not saved. The Manager was kept open."); return; }
            await SettleBackgroundMissionScanAsync(token);
            if (IsDisposed || Disposing) return;
            await prepared.StartHelperAsync(token);
            if (IsDisposed || Disposing) return;
            var closed = false;
            Exception? closeFailure = null;
            void Authorize(object? sender, FormClosedEventArgs args)
            {
                closed = true;
                try { prepared.AuthorizeAfterFormClosed(); }
                catch (Exception error) { closeFailure = error; }
            }
            FormClosed += Authorize;
            try
            {
                Close(); // Existing FormClosing handlers may cancel; only FormClosed authorizes replacement.
                if (!closed) _updatesError = ManagerLocalization.Translate("Closing was cancelled. No Manager update was installed.");
                if (closeFailure is not null)
                    MessageBox.Show(ManagerLocalization.Translate("The update could not start. Your original Manager was kept.{0}{1}",
                            Environment.NewLine, closeFailure.Message), ManagerLocalization.Translate("Update Manager"), MessageBoxButtons.OK, MessageBoxIcon.Warning);
            }
            finally { FormClosed -= Authorize; }
        }
        catch (OperationCanceledException) { if (!IsDisposed && !Disposing) _updatesError = ManagerLocalization.Translate("The update was cancelled. Your original Manager was kept."); }
        catch (Exception error) { if (!IsDisposed && !Disposing) _updatesError = error.Message; }
        finally { if (!IsDisposed && !Disposing) { _updatesInstalling = false; RefreshUpdatesPresentation(); } }
    }

    private async Task SettleBackgroundMissionScanAsync(CancellationToken token)
    {
        if (_missionFilesBackgroundTask is not { IsCompleted: false } scan) return;
        _missionFilesScan?.Cancellation.Cancel();
        await scan;
        token.ThrowIfCancellationRequested();
    }

    private sealed class ManagerUpdateNoticeForm(int zoom) : ManagerDialog(zoom)
    {
        protected override bool ShowWithoutActivation => true;
    }

    private void OnManagerNoticeReadinessChanged(object? sender, EventArgs args)
    {
        RefreshManagerUpdateNotice();
        // Native dialogs can activate their owner just before re-enabling its HWND.
        if (!_updatesDisposed && !IsDisposed && !Disposing && IsHandleCreated &&
            (_managerNoticePendingVersion is not null || _managerUpdateNotice is not null))
            BeginInvoke((Action)RefreshManagerUpdateNotice);
    }

    private void OnManagerNoticeAppearanceChanged(object? sender, EventArgs args)
    {
        if (_managerUpdateNotice is { IsDisposed: false } notice) LayoutManagerUpdateNotice(notice);
    }

    private void TrackManagerNoticeModal(Form? modal)
    {
        if (ReferenceEquals(_managerNoticeModal, modal)) return;
        if (_managerNoticeModal is not null) _managerNoticeModal.FormClosed -= OnManagerNoticeModalClosed;
        _managerNoticeModal = modal;
        if (modal is not null) modal.FormClosed += OnManagerNoticeModalClosed;
    }

    private void OnManagerNoticeModalClosed(object? sender, FormClosedEventArgs args)
    {
        TrackManagerNoticeModal(null);
        // A modal's owner can be re-enabled before ShowDialog has finished hiding it.
        if (!_updatesDisposed && !IsDisposed && !Disposing && IsHandleCreated)
            BeginInvoke((Action)RefreshManagerUpdateNotice);
    }

    private void RefreshManagerUpdateNotice()
    {
        if (_updatesDisposed || IsDisposed || Disposing) return;
        var result = _updatesResult;
        var manager = result?.Manager.Data;
        if (result?.AutomaticChecksEnabled != true || !result.ManagerUpdateAvailable ||
            result.Manager.Status != UpdateFeedStatus.Fresh || _updatesInstalling)
        {
            TrackManagerNoticeModal(null);
            _managerNoticePendingVersion = null;
            _managerUpdateNotice?.Close();
            return;
        }
        if (_managerUpdateNotice?.Tag is Version shown && shown != manager!.Version)
            _managerUpdateNotice.Close();
        if (_managerNoticePendingVersion is { } pending && pending != manager!.Version)
            _managerNoticePendingVersion = null;
        if (_managerUpdateNotice is null && (_managerNoticePendingVersion is null ||
            _announcedManagerVersions.Contains(manager!.Version))) return;

        var modal = OwnedForms.FirstOrDefault(owned => owned.Visible && owned.Modal);
        TrackManagerNoticeModal(modal);
        var ready = !_startupPreparationPending && !_configLoadingOperation && Visible && Enabled && Opacity == 1 &&
            SingleInstanceCoordinator.IsWindowEnabled(Handle) &&
            WindowState != FormWindowState.Minimized && modal is null;
        if (!ready)
        {
            _managerUpdateNotice?.Hide();
            return;
        }
        if (_managerUpdateNotice is { } existing)
        {
            if (!existing.Visible) { LayoutManagerUpdateNotice(existing); existing.Show(); }
            return;
        }
        if (_updatesBusy) return;

        var notice = new ManagerUpdateNoticeForm(_uiZoomPercent)
        {
            Name = "ManagerUpdateNotice", Tag = manager!.Version,
            StartPosition = FormStartPosition.Manual, FormBorderStyle = FormBorderStyle.FixedDialog,
            ShowInTaskbar = false, MinimizeBox = false, MaximizeBox = false, Font = Font,
            AutoScaleMode = AutoScaleMode.None
        };
        var content = new TableLayoutPanel { Dock = DockStyle.Fill, ColumnCount = 1, RowCount = 2 };
        content.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        content.RowStyles.Add(new RowStyle(SizeType.Percent, 100));
        content.RowStyles.Add(new RowStyle(SizeType.AutoSize));
        content.Controls.Add(new Label { AutoSize = true, Dock = DockStyle.Fill, Margin = Padding.Empty });
        var actions = new FlowLayoutPanel { Dock = DockStyle.Fill, AutoSize = true, WrapContents = true, Margin = Padding.Empty };
        var update = MakeButton("", () =>
        {
            notice.Close();
            _ = UpdateManagerFromNoticeAsync(); // The existing action owns confirmation, Save and updater authorization.
        });
        update.Name = "FilesUpdatesManagerAction";
        ((PreviewButton)update).AccentOutline = true;
        var later = MakeButton("", () => notice.Close());
        actions.Controls.Add(update);
        actions.Controls.Add(later);
        content.Controls.Add(actions);
        notice.Controls.Add(content);
        notice.AcceptButton = update;
        notice.CancelButton = later;
        notice.FormClosed += (_, _) => { if (ReferenceEquals(_managerUpdateNotice, notice)) _managerUpdateNotice = null; };
        _managerUpdateNotice = notice;
        LayoutManagerUpdateNotice(notice);
        _announcedManagerVersions.Add(manager.Version);
        _managerNoticePendingVersion = null;
        notice.Show(this);
    }

    private void LayoutManagerUpdateNotice(ManagerUpdateNoticeForm notice)
    {
        notice.SuspendLayout();
        try
        {
            notice.Font = Font;
            notice.Text = ManagerLocalization.Translate("New Manager available");
            var content = notice.BodyControls.OfType<TableLayoutPanel>().Single();
            var version = (Version)notice.Tag!;
            content.Controls.OfType<Label>().Single().Text = ManagerLocalization.Translate(
                "Foothold Config Manager {0} is available.{1}{1}You are running {2}. Would you like to update?",
                version.ToString(version.Revision == 0 ? 3 : 4), Environment.NewLine, ManagerBuildInfo.VersionText);
            ((Button)notice.AcceptButton!).Text = AppMode.IsExportedUserBuild
                ? ManagerLocalization.Translate("Update Manager") : ManagerLocalization.Translate("View download");
            ((Button)notice.CancelButton!).Text = ManagerLocalization.Translate("Later");
            content.Padding = new Padding(Zoomed(18));
            notice.BodySize = FittedDialogClientSize(500, 210, 360, 190);
            foreach (var button in content.Controls.OfType<FlowLayoutPanel>().Single().Controls.OfType<Button>())
            {
                button.Dock = DockStyle.None;
                button.Margin = new Padding(0, Zoomed(12), Zoomed(10), 0);
                SizeDialogButton(button, 110);
            }
            ApplyDialogChrome(notice);
            notice.ApplyCaption();
            var area = Screen.FromControl(this).WorkingArea;
            notice.Location = new Point(Math.Clamp(Left + (Width - notice.Width) / 2, area.Left, Math.Max(area.Left, area.Right - notice.Width)),
                Math.Clamp(Top + (Height - notice.Height) / 2, area.Top, Math.Max(area.Top, area.Bottom - notice.Height)));
        }
        finally { notice.ResumeLayout(true); }
    }

    private void DisposeUpdates()
    {
        if (_updatesDisposed) return;
        _updatesDisposed = true;
        Activated -= OnManagerNoticeReadinessChanged;
        Deactivate -= OnManagerNoticeReadinessChanged;
        EnabledChanged -= OnManagerNoticeReadinessChanged;
        VisibleChanged -= OnManagerNoticeReadinessChanged;
        Resize -= OnManagerNoticeReadinessChanged;
        FontChanged -= OnManagerNoticeAppearanceChanged;
        BackColorChanged -= OnManagerNoticeAppearanceChanged;
        TrackManagerNoticeModal(null);
        _managerNoticePendingVersion = null;
        _managerUpdateNotice?.Dispose();
        _managerUpdateNotice = null;
        DisposeMissionDownloadState();
        _updatesLifetime.Cancel();
        _updatesLifetime.Dispose();
        _updatesHeadingFont?.Dispose();
        _updatesSectionFont?.Dispose();
    }
}
