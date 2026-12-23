using System.Diagnostics;

namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    private MissionDownloadService? _missionDownloadService;
    private Task? _missionDownloadJob;
    private CancellationTokenSource? _missionDownloadCancellation;
    private bool _missionDownloadBusy, _missionCloseRequested;

    private async Task RunMissionDownloadJobAsync()
    {
        if (_missionDownloadBusy || _configLoadingOperation || _updatesInstalling || _updatesBusy || _missionDownloadRelease is null) return;
        var assets = _missionAssetChecks.Values.Where(check => check.Checked).Select(check => (MissionReleaseAsset)check.Tag!).ToArray();
        if (assets.Length == 0) return;
        if (_missionDestination?.SelectedItem is SavedRemoteInstance remote)
        {
            await RunRemoteMissionDownloadAsync(_missionDownloadRelease, assets, remote);
            return;
        }
        var zipOnly = _missionZipOnly!.Checked;
        var registerServer = !zipOnly && CanOfferDownloadServerRegistration && _missionDownloadRegisterServer?.Checked == true;
        var destination = (_missionDestination!.SelectedItem as InstanceItem)?.Profile;
        if (!zipOnly && destination is null) return;
        var hasConfig = IsMissionConfigTarget(destination?.ConfigPath);
        var instances = SelectedMissionConfigTargets.Select(item => item.Profile).ToArray();
        if (!zipOnly && hasConfig && _missionUpdateConfig!.Checked && instances.Length == 0)
        { MessageBox.Show(this, ManagerLocalization.Translate("Select the instances whose Config files should be updated."), ManagerLocalization.Translate("Download missions")); return; }
        HideCurrentGridSelectionHighlights();
        if (!zipOnly && (_missionUpdateConfig!.Checked || _missionUseProfiles!.Checked || _missionApplyOptions!.Checked) && HasChanges())
        { MessageBox.Show(this, ManagerLocalization.Translate("Save or reload pending configuration changes before preparing modified missions."), ManagerLocalization.Translate("Download missions")); return; }
        var zipDirectory = zipOnly || _missionKeepZip!.Checked
            ? Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.UserProfile), "Downloads") : "";
        if (!zipOnly && _missionUseProfiles!.Checked && _missionProfileChoices.Any(choice => choice.SelectedItem is not WeatherNamedProfile))
        { MessageBox.Show(this, ManagerLocalization.Translate("Choose each saved profile, or turn profile missions off."), ManagerLocalization.Translate("Download missions")); return; }
        var selectedProfiles = !zipOnly && _missionUseProfiles!.Checked
            ? _missionProfileChoices.Select(choice => choice.SelectedItem as WeatherNamedProfile
                ?? throw new InvalidDataException(ManagerLocalization.Translate("Choose each saved profile.")))
                .Select(profile => new ProfileMissionSnapshot(profile.Name, profile.Settings)).ToArray()
            : Array.Empty<ProfileMissionSnapshot>();
        if (!zipOnly && _missionUseProfiles!.Checked && selectedProfiles.Length == 0)
        { MessageBox.Show(this, ManagerLocalization.Translate("Add at least one saved profile, or turn profile missions off."), ManagerLocalization.Translate("Download missions")); return; }
        var release = _missionDownloadRelease;
        var applyOptions = !zipOnly && _missionApplyOptions!.Checked;
        var options = applyOptions ? _weatherWindow!.ReadMissionOptions() : null;
        var updateConfig = !zipOnly && _missionUpdateConfig!.Checked;
        var copyWarehouses = !zipOnly && _missionCopyWarehouses?.Checked == true;
        var warehouseSources = CaptureMissionWarehouseChoices();
        var collision = (MissionCollisionPolicy)_missionCollision!.SelectedIndex;
        var keepZip = _missionKeepZip!.Checked;
        var openFolder = _missionOpenFolder!.Checked;
        var missionDirectory = destination is null ? "" : RuntimeSettings.ResolveMissionsDirectory(destination) ?? "";
        var frozenDestination = destination is null ? new ServerProfileSettings { Name = "Downloads" }
            : new ServerProfileSettings { Id = destination.Id, Name = destination.Name,
                ConfigPath = hasConfig ? destination.ConfigPath : "", MissionDirectory = missionDirectory };
        try { if (!zipOnly) missionDirectory = CaptureCustomMissionOutputDirectory() ?? missionDirectory; }
        catch (InvalidDataException error) { _missionDownloadSummary!.Text = error.Message; return; }
        string? savesFolder = null;
        if (updateConfig && !hasConfig)
        {
            // A custom output directory does not establish which DCS instance owns the Config.
            if (!_missionCustomFolderEnabled) savesFolder = DownloadConfigSavesFolder(missionDirectory);
            if (savesFolder is null)
            {
                using var folder = new FolderBrowserDialog
                {
                    Description = ManagerLocalization.Translate("Choose the DCS Missions folder for the Config to review or create."),
                    SelectedPath = RuntimeSettings.GetBestInitialDirectory()
                };
                if (folder.ShowDialog(this) != DialogResult.OK) return;
                savesFolder = DownloadConfigSavesFolder(folder.SelectedPath);
                if (savesFolder is null)
                {
                    MessageBox.Show(this, ManagerLocalization.Translate("Select a DCS Missions folder or its Saves folder."),
                        ManagerLocalization.Translate("Download missions"));
                    return;
                }
            }
        }
        var registrationTargets = registerServer ? CaptureDownloadServerRegistrationTargets() : [];
        _missionDownloadBusy = true;
        _missionDownloadsPanel!.Enabled = false;
        _missionDownloadResultDetails!.Hide();
        _missionDownloadResultsToggle!.Hide();
        _missionDownloadResultsToggle.Text = ManagerLocalization.Translate("Show installed files");
        UpdateMissionDownloadLocation(null);
        _missionDownloadCancellation = CancellationTokenSource.CreateLinkedTokenSource(_updatesLifetime.Token);
        var cancellation = _missionDownloadCancellation;
        RefreshUpdatesPresentation();
        ReviewedMissionDownload? reviewed = null;
        MissionDownloadResult? result = null;
        IReadOnlyList<DcsServerActionOutcome> serverOutcomes = [];
        try
        {
            _missionDownloadService ??= new MissionDownloadService();
            await RunConfigLoadingAsync(async (progress, token) =>
            {
                var prepared = await _missionDownloadService.PrepareAsync(release, assets, progress, token);
                token.ThrowIfCancellationRequested();
                IReadOnlyList<PreparedMissionTemplate> templates = prepared.Templates;
                token.ThrowIfCancellationRequested();
                IReadOnlyList<MissionConfigTarget> targets = [];
                IReadOnlyDictionary<string, MissionConfigSource> sources = new Dictionary<string, MissionConfigSource>();
                if (updateConfig)
                {
                    var choices = MissionConfigTargetChoices(templates, instances, savesFolder);
                    if (choices.Length == 0) throw new InvalidDataException(ManagerLocalization.Translate("The selected missions contain no Config defaults to update."));
                    targets = choices.Where(choice => choice.Selected).Select(choice => choice.Target).ToArray();
                    if (targets.Count == 0 && savesFolder is null)
                        throw new InvalidDataException(ManagerLocalization.Translate(
                            "These mission defaults do not match the selected instances’ current Normal/WW2 Config. Select an instance using the matching Config, or turn Update Config after download off."));
                    var candidates = targets.Select(target => Path.GetFileName(target.Path)).Distinct(StringComparer.OrdinalIgnoreCase)
                        .ToDictionary(variant => variant, variant => MissionConfigSourceChoices(templates, variant), StringComparer.OrdinalIgnoreCase);
                    if (targets.Count > 0 && candidates.Values.All(items => items.Length == 1))
                        sources = candidates.ToDictionary(pair => pair.Key, pair => pair.Value[0], StringComparer.OrdinalIgnoreCase);
                    else
                    {
                        using var dialog = CreateMissionConfigDialog(templates, choices);
                        using var modal = _loadingScreen?.SuspendForModal(dialog);
                        if (dialog.ShowDialog(this) != DialogResult.OK) return;
                        targets = dialog.Controls.Find("MissionDownloadConfigPaths", true).OfType<CheckedListBox>().Single()
                            .CheckedItems.Cast<MissionConfigTarget>().ToArray();
                        sources = dialog.Controls.Find("MissionDownloadConfigSources", true).Single().Controls.OfType<ComboBox>()
                            .Where(choice => choice.Enabled).ToDictionary(choice => (string)choice.Tag!,
                                choice => (MissionConfigSource)choice.SelectedItem!, StringComparer.OrdinalIgnoreCase);
                    }
                    if (savesFolder is not null) frozenDestination.ConfigPath = targets[0].Path;
                }
                var selection = new MissionDownloadSelection { Release = release, Assets = assets, Prepared = prepared, Templates = templates,
                    Destination = frozenDestination, MissionDirectory = missionDirectory,
                    ConfigTargets = targets, ConfigSources = sources, Profiles = selectedProfiles,
                    ApplyCurrentMissionOptions = applyOptions, CurrentMissionOptions = options, UpdateConfig = updateConfig,
                    CopyWarehouses = copyWarehouses, WarehouseSources = warehouseSources,
                    CollisionPolicy = zipOnly ? collision : MissionCollisionPolicy.KeepBoth, CheckMissionCollisions = !zipOnly,
                    KeepZip = keepZip, ZipOnly = zipOnly, OpenFolder = openFolder, ZipDirectory = zipDirectory };
                while (true)
                {
                    var candidate = await PrepareReviewedMissionDownloadAsync(selection, progress, token);
                    token.ThrowIfCancellationRequested();
                    if (selection.CheckMissionCollisions)
                    {
                        if (!ResolveMissionDownloadCollisions(candidate, output =>
                        {
                            token.ThrowIfCancellationRequested();
                            using var dialog = CreateMissionDownloadNameDialog(candidate, output);
                            using var modal = _loadingScreen?.SuspendForModal(dialog);
                            if (dialog.ShowDialog(this) != DialogResult.OK) return null;
                            token.ThrowIfCancellationRequested();
                            return ((string OutputPath, MissionCollisionPolicy Policy, MissionPathIdentity Identity)?)dialog.Tag;
                        })) break;
                        if (savesFolder is null && candidate.Creations.Count == 0)
                        {
                            candidate.CreationApproved = true;
                            candidate.ReplacementApproved = true;
                            reviewed = candidate;
                            break;
                        }
                    }
                    else if (collision != MissionCollisionPolicy.AskReplace)
                    {
                        candidate.CreationApproved = true;
                        candidate.ReplacementApproved = false;
                        reviewed = candidate;
                        break;
                    }
                    using var reviewDialog = CreateMissionInstallReview(candidate);
                    using var reviewModal = _loadingScreen?.SuspendForModal(reviewDialog);
                    var decision = reviewDialog.ShowDialog(this);
                    if (decision == DialogResult.Retry && candidate.RevisedWarehouseSources is not null)
                    {
                        ApplyMissionWarehouseReviewChoices(candidate.RevisedWarehouseSources);
                        selection = selection with { WarehouseSources = candidate.RevisedWarehouseSources };
                        continue;
                    }
                    if (decision == DialogResult.OK) reviewed = candidate;
                    break;
                }
            }, cancellation.Token, ManagerLocalization.Translate("Preparing mission downloads…"), finishCommittedPreparation: true, errorTitle: ManagerLocalization.Translate("Download missions"));
            if (reviewed is not null && !cancellation.IsCancellationRequested && !IsDisposed && !Disposing)
                await RunConfigLoadingAsync(async (progress, token) =>
                {
                    result = await ExecuteMissionDownloadAsync(reviewed, progress, token);
                    try
                    {
                        if (registerServer && !result.Cancelled && !token.IsCancellationRequested)
                            serverOutcomes = await RegisterCreatedMissionsAsync(result.Installed, registrationTargets, progress, token);
                    }
                    finally
                    {
                        try { await RefreshMissionFilesAfterFullInstallAsync(result.Installed); }
                        catch (OperationCanceledException) when (_updatesLifetime.IsCancellationRequested || _missionCloseRequested) { }
                        catch (Exception error) { result.Warnings.Add(ManagerLocalization.Translate("Could not refresh mission update status: {0}", error.Message)); }
                    }
                }, cancellation.Token, ManagerLocalization.Translate("Installing missions…"), finishCommittedPreparation: true, errorTitle: ManagerLocalization.Translate("Download missions"));
        }
        catch (OperationCanceledException) when (cancellation.IsCancellationRequested) { }
        catch (Exception error)
        {
            if (!IsDisposed && !Disposing) MessageBox.Show(this, error.Message, ManagerLocalization.Translate("Download missions"), MessageBoxButtons.OK, MessageBoxIcon.Error);
        }
        finally
        {
            _missionDownloadBusy = false;
            _missionDownloadCancellation = null;
            cancellation.Dispose();
            if (!IsDisposed && !Disposing)
            {
                _missionDownloadsPanel.Enabled = true;
                if (result is not null && result.Installed.Count > 0) RecordInstalledMissionWarehouseSources(result.Installed);
                if (result is not null && reviewed is not null && !zipOnly)
                {
                    _missionDownloadsRendering = true;
                    try
                    {
                        foreach (var group in reviewed.Outputs.GroupBy(output => output.Template.Asset.Id))
                            if (group.All(output => result.Installed.Contains(output.OutputPath, StringComparer.OrdinalIgnoreCase))
                                && _missionAssetChecks.TryGetValue(group.Key, out var check)) check.Checked = false;
                    }
                    finally { _missionDownloadsRendering = false; }
                }
                RefreshMissionDownloadSelection();
                PresentMissionDownloadResultSummary(result);
                if (result is not null)
                {
                    var lines = result.Installed.Select(path => ManagerLocalization.Translate("Installed: {0}", path))
                        .Concat(result.UpdatedConfigs.Select(path => ManagerLocalization.Translate("Config updated: {0}", path)))
                        .Concat(result.SavedZips.Select(path => ManagerLocalization.Translate("ZIP saved: {0}", path)))
                        .Concat(result.Skipped.Select(path => ManagerLocalization.Translate("Skipped: {0}", path)))
                        .Concat(result.Failed.Select(path => ManagerLocalization.Translate("Not installed: {0}", path)))
                        .Concat(result.FailedConfigs.Select(path => ManagerLocalization.Translate("Config not updated: {0}", path)))
                        .Concat(result.Warnings.Select(warning => ManagerLocalization.Translate("Warning: {0}", warning)))
                        .Concat(serverOutcomes.Select(FormatServerRegistrationOutcome));
                    _missionDownloadResultDetails.Text = string.Join(Environment.NewLine, lines);
                    _missionDownloadResultsToggle!.Show();
                }
                if (_missionDownloadService is not null && _missionDownloadService.CleanupWarnings.Count > 0)
                {
                    _missionDownloadResultDetails.Text += Environment.NewLine + string.Join(Environment.NewLine,
                        _missionDownloadService.CleanupWarnings.Select(warning => ManagerLocalization.Translate("Warning: {0}", warning)));
                    _missionDownloadResultsToggle!.Show();
                }
                UpdateMissionDownloadLocation(result);
                RefreshUpdatesPresentation();
                if (openFolder && result is not null && (result.Installed.Count > 0 || result.SavedZips.Count > 0))
                {
                    var folder = Path.GetDirectoryName(result.Installed.Concat(result.SavedZips).First())!;
                    OpenMissionDownloadFolder(folder);
                }
            }
            if (_updatesDisposed) DisposeMissionDownloadState();
            if (_missionCloseRequested && !IsDisposed && !Disposing) { _missionCloseRequested = false; Close(); }
        }
    }

    private async Task RunRemoteMissionDownloadAsync(
        FootholdReleaseInfo release, MissionReleaseAsset[] assets, SavedRemoteInstance target)
    {
        const string title = "Download missions";
        if (MessageBox.Show(this, ManagerLocalization.Translate("Download the selected maps and install them on {0}? Existing missions will be kept.", target),
                ManagerLocalization.Translate(title), MessageBoxButtons.YesNo, MessageBoxIcon.Question,
                MessageBoxDefaultButton.Button2) != DialogResult.Yes) return;

        var credentialTarget = RemoteCredentials.Target(target.Host, target.Port, target.UseHttps, target.User);
        var password = RemoteCredentials.Read(credentialTarget) ?? PromptForText(title,
            ManagerLocalization.Translate("Windows password for {0} on {1}", target.User, target.Host),
            confirmText: "Connect", password: true);
        if (string.IsNullOrEmpty(password)) return;

        var connection = new RemoteNodeConnection(target.Host, target.Port, target.User, password, target.SavedGames)
            { UseHttps = target.UseHttps };
        _missionDownloadBusy = true;
        _missionDownloadsPanel!.Enabled = false;
        _missionDownloadResultDetails!.Hide();
        _missionDownloadResultsToggle!.Hide();
        _missionDownloadResultsToggle.Text = ManagerLocalization.Translate("Show installed files");
        UpdateMissionDownloadLocation(null);
        using var cancellation = CancellationTokenSource.CreateLinkedTokenSource(_updatesLifetime.Token);
        _missionDownloadCancellation = cancellation;
        var details = new List<string>();
        var installed = 0;
        var kept = 0;
        var total = 0;
        var attempted = 0;
        var cancelled = false;
        try
        {
            RefreshUpdatesPresentation();
            _missionDownloadService ??= new MissionDownloadService();
            await RunConfigLoadingAsync(async (progress, token) =>
            {
                var prepared = await _missionDownloadService.PrepareAsync(release, assets, progress, token);
                var missions = prepared.Templates;
                total = missions.Count;
                if (missions.Select(mission => mission.Name).Distinct(StringComparer.OrdinalIgnoreCase).Count() != total)
                    throw new InvalidDataException(ManagerLocalization.Translate("The selected release ZIPs include duplicate mission filenames."));
                try
                {
                    foreach (var mission in missions)
                    {
                        token.ThrowIfCancellationRequested();
                        attempted++;
                        progress.Report(new LoadingProgress(ManagerLocalization.Translate("Uploading {0} to {1}…", mission.Name, target.Host), attempted - 1, total));
                        RemotePublishResult outcome;
                        try
                        {
                            outcome = await RemoteWinRm.InstallMissionAsync(connection, target.Profile,
                                mission.SourcePath, token, mission.Name, mission.Sha256);
                        }
                        catch (Exception error) when (error is IOException or TimeoutException or UnauthorizedAccessException
                            or System.ComponentModel.Win32Exception or System.Text.Json.JsonException)
                        {
                            details.Add(ManagerLocalization.Translate("Could not verify {0} · {1}", mission.Name, error.Message));
                            break;
                        }

                        if (outcome.Status == "installed")
                        {
                            installed++;
                            details.Add(ManagerLocalization.Translate("Installed and verified · {0}", mission.Name));
                        }
                        else if (outcome.Status == "exists")
                        {
                            kept++;
                            details.Add(ManagerLocalization.Translate("Existing mission kept · {0}", mission.Name));
                        }
                        else
                        {
                            details.Add(ManagerLocalization.Translate("Server did not confirm installation · {0}", mission.Name));
                        }
                    }
                }
                catch (OperationCanceledException) when (token.IsCancellationRequested)
                {
                    cancelled = true;
                }
            }, cancellation.Token, ManagerLocalization.Translate("Preparing mission downloads…"), errorTitle: ManagerLocalization.Translate(title));
        }
        finally
        {
            _missionDownloadBusy = false;
            _missionDownloadCancellation = null;
            if (!IsDisposed && !Disposing)
            {
                _missionDownloadsPanel.Enabled = true;
                var status = cancelled || cancellation.IsCancellationRequested ? "Cancelled · {0}" : "Remote install · {0}";
                _missionDownloadResultSummary = total == 0
                    ? () => ManagerLocalization.Translate("No remote installation started.")
                    : () => ManagerLocalization.Translate(status, target)
                        + Environment.NewLine + ManagerLocalization.Translate(
                            "{0} installed and verified, {1} existing kept, {2} unconfirmed, {3} not attempted.",
                            installed, kept, attempted - installed - kept, total - attempted);
                _missionDownloadResultDetails.Text = string.Join(Environment.NewLine, details);
                if (details.Count != 0) _missionDownloadResultsToggle.Show();
                RefreshMissionDownloadSelection(retainResultSummary: true);
                RefreshUpdatesPresentation();
            }
            if (_updatesDisposed) DisposeMissionDownloadState();
            if (_missionCloseRequested && !IsDisposed && !Disposing) { _missionCloseRequested = false; Close(); }
        }
    }

    private void PresentMissionDownloadResultSummary(MissionDownloadResult? result)
    {
        if (result is null)
            _missionDownloadResultSummary = static () => ManagerLocalization.Translate("No installation started. Your prepared downloads remain available to try again.");
        else
        {
            var missions = result.Installed.Count;
            var configs = result.UpdatedConfigs.Count;
            var zips = result.SavedZips.Count;
            _missionDownloadResultSummary = result.Cancelled
                ? () => ManagerLocalization.Translate("Cancelled · {0} mission(s), {1} Config(s), {2} ZIP(s).", missions, configs, zips)
                : () => ManagerLocalization.Translate("Finished · {0} mission(s), {1} Config(s), {2} ZIP(s).", missions, configs, zips);
        }
        _missionDownloadSummary!.Text = _missionDownloadResultSummary();
    }

    private void UpdateMissionDownloadLocation(MissionDownloadResult? result)
    {
        _missionDownloadResultFolder = result?.Installed.FirstOrDefault() is { } path ? Path.GetDirectoryName(path) : null;
        _missionDownloadOpenLocation!.Enabled = _missionDownloadResultFolder is not null;
        _missionDownloadOpenLocation.Visible = _missionDownloadResultFolder is not null;
    }

    private void OpenMissionDownloadFolder(string folder)
    {
        try { Process.Start(new ProcessStartInfo(folder) { UseShellExecute = true }); }
        catch (Exception error) { _missionDownloadSummary!.Text += Environment.NewLine + ManagerLocalization.Translate("Could not open the result folder: {0}", error.Message); }
    }

    private bool _missionDownloadLifetimeRegistered;
    private void EnsureMissionDownloadLifetime()
    {
        if (_missionDownloadLifetimeRegistered) return;
        LoadCustomMissionOutputFolder();
        LoadMissionSourceFolders();
        FormClosing += OnMissionDownloadClosing;
        _missionDownloadLifetimeRegistered = true;
    }
    private void OnMissionDownloadClosing(object? sender, FormClosingEventArgs e)
    {
        if (!_missionDownloadBusy && _missionFilesBackgroundTask is not { IsCompleted: false }) return;
        _missionFilesScan?.Cancellation.Cancel();
        if (e.CloseReason == CloseReason.WindowsShutDown) { _missionDownloadCancellation?.Cancel(); return; }
        e.Cancel = true;
        _missionCloseRequested = true;
        _missionDownloadCancellation?.Cancel();
    }

    private void DisposeMissionDownloadState()
    {
        _missionDownloadCancellation?.Cancel();
        _missionFilesScan?.Cancellation.Cancel();
        if (_missionDownloadBusy || _missionFilesScan is not null) return; // Settle shared scan work before disposing its service.
        _missionDownloadService?.Dispose();
        _missionDownloadService = null;
        _missionFilesService?.Dispose();
        _missionFilesService = null;
        _missionFilesPreparation = null;
    }
}
