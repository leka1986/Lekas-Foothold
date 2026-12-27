namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    private sealed class InstanceImportPlan
    {
        public bool CreateMissing { get; set; }
        public MissionPathIdentity? ReviewedIdentity { get; set; }
        private readonly string _name;
        public string Name => Remote?.Name ?? _name;
        public InstanceImportRemote? Remote { get; set; }
        public ConfigDocument Current { get; }
        public ConfigDocument Output { get; }
        public ConfigDocument? PreviousDefaults { get; }
        public MizMergePreview Preview { get; }
        public List<SelectableValueChoice> ValueChoices { get; }
        public List<SelectableValueChoice> TableChoices { get; }
        public List<SelectableValueChoice> Choices { get; }
        public InstanceImportPlan(string name, ConfigDocument current, ConfigDocument output,
            ConfigDocument? previousDefaults, MizMergePreview preview,
            List<SelectableValueChoice> valueChoices, List<SelectableValueChoice> tableChoices)
        {
            _name = name; Current = current; Output = output; PreviousDefaults = previousDefaults;
            Preview = preview; ValueChoices = valueChoices; TableChoices = tableChoices;
            Choices = valueChoices.Concat(tableChoices).ToList();
            foreach (var choice in Choices) choice.ImportPlan = this;
        }
    }

    private static InstanceImportPlan PrepareInstanceImport(ConfigDocument current, ConfigDocument incoming,
        ConfigDocument? previousDefaults, string name)
    {
        var preview = MergeCurrentConfigIntoNewConfig(current, incoming, previousDefaults);
        var values = preview.KeptValues.Select(item => new SelectableValueChoice(
            item.Key, item.CurrentValue, item.NewDefault, item.Entry.EffectiveDescription)).ToList();
        var tables = BuildKeptTableChoices(preview, ManagerLocalization.Translate("current table text"), ManagerLocalization.Translate("new source table text"));
        return new InstanceImportPlan(name, current, incoming, previousDefaults, preview, values, tables);
    }

    private static void ApplyInstanceImportChoices(InstanceImportPlan plan)
    {
        ApplyKeptTableChoices(plan.Output, plan.Preview, plan.TableChoices);
        ApplyKeptValueChoices(plan.Output, plan.Preview, plan.ValueChoices);
    }
    private sealed record InstanceImportTarget(string Name, string? LocalPath, SavedRemoteInstance? Remote, bool IsCurrent);

    private sealed class InstanceImportDraft(string path)
    {
        public string Path { get; } = path;
        public bool Keep { get; set; }
    }

    private sealed record InstanceImportRemote(string Name, InstanceImportDraft? PreviewDraft,
        Func<string, CancellationToken, Task<(string Message, bool Verified)>> Publish);

    private sealed class InstanceImportScope : IDisposable
    {
        private readonly MainForm _owner;
        private readonly List<InstanceImportDraft> _previewDrafts = new();
        private readonly Func<RemoteNodeConnection, string, string, CancellationToken, Task<RemoteConfigCopy>> _readRemote;
        private readonly Func<RemoteNodeConnection, string, string, string, CancellationToken, Task<(string Message, bool Verified)>> _publishRemote;
        private readonly IReadOnlyList<InstanceImportPlan> _currentPlans;
        private IReadOnlyList<InstanceImportPlan> _batchPlans = [];
        private CancellationTokenSource? _preparationCts;
        private Task? _preparationTask;

        public InstanceImportPlan Current { get; }
        public bool IsBatch { get; private set; }
        public IReadOnlyList<InstanceImportPlan> Plans => IsBatch ? _batchPlans : _currentPlans;
        public IReadOnlyList<InstanceImportTarget> Targets { get; }
        public IReadOnlyList<InstanceImportTarget> Selection { get; private set; }
        public List<string> Skipped { get; } = new();
        public ConfigDocument CleanSource { get; }

        public InstanceImportScope(MainForm owner, InstanceImportPlan current, ConfigDocument cleanSource,
            Func<RemoteNodeConnection, string, string, CancellationToken, Task<RemoteConfigCopy>>? readRemote = null,
            Func<RemoteNodeConnection, string, string, string, CancellationToken, Task<(string Message, bool Verified)>>? publishRemote = null)
        {
            _owner = owner;
            _readRemote = readRemote ?? RemoteWinRm.ReadConfigAsync;
            _publishRemote = publishRemote ?? PublishSavedRemoteDraftAsync;
            Current = current;
            CleanSource = cleanSource;
            _currentPlans = [current];
            var currentPath = current.Current.Path;
            var fileName = Path.GetFileName(currentPath);
            var activeRemote = owner._openRemoteInstanceDraft is { } open && PathsEqual(open.Path, currentPath)
                ? open.Instance : null;
            var currentTarget = new InstanceImportTarget(activeRemote?.ToString() ?? current.Name,
                currentPath, activeRemote, IsCurrent: true);
            var targets = new List<InstanceImportTarget> { currentTarget };
            var localPaths = new HashSet<string>(StringComparer.OrdinalIgnoreCase) { Path.GetFullPath(currentPath) };
            foreach (var profile in owner._settings.ServerProfiles)
            {
                var path = ResolveMatchingCopyTargetPath(profile.ConfigPath, fileName);
                if (File.Exists(path) && localPaths.Add(Path.GetFullPath(path)))
                    targets.Add(new InstanceImportTarget(profile.Name, path, null, IsCurrent: false));
            }
            foreach (var remote in owner._settings.RemoteInstances)
            {
                if (remote.File == fileName && !targets.Any(target => target.Remote?.MatchesTarget(remote) == true))
                    targets.Add(new InstanceImportTarget(remote.ToString(), null, remote, IsCurrent: false));
            }
            Targets = targets;
            Selection = [currentTarget];
        }

        public void SelectCurrent()
        {
            Current.Remote = null;
            IsBatch = false;
            _batchPlans = [];
            Skipped.Clear();
        }

        public Task PrepareSelectionAsync(IReadOnlyList<InstanceImportTarget> selection, IWin32Window owner)
        {
            Current.Remote = null;
            IsBatch = true;
            Selection = selection;
            _batchPlans = [];
            Skipped.Clear();
            _preparationCts?.Dispose();
            _preparationCts = new CancellationTokenSource();
            return _preparationTask = BuildSelectionAsync(owner, _preparationCts.Token);
        }

        public void CancelPreparation() => _preparationCts?.Cancel();

        public async Task CancelAndWaitForPreparationAsync()
        {
            var task = _preparationTask;
            if (task is null) return;
            CancelPreparation();
            try { await task; }
            catch (OperationCanceledException) when (_preparationCts?.IsCancellationRequested == true) { }
        }

        private async Task BuildSelectionAsync(IWin32Window owner, CancellationToken token)
        {
            var plans = new List<InstanceImportPlan>();
            var passwords = new Dictionary<string, string?>(StringComparer.Ordinal);
            List<StoredMizDefaultsInfo>? defaultSources = null;
            var cachedDefaults = new Dictionary<string, ConfigDocument>(StringComparer.OrdinalIgnoreCase);
            ConfigDocument? LoadPreviousDefaults(string path)
            {
                defaultSources ??= LoadStoredRestoreDefaultsSources();
                var source = SelectStoredMizDefaultsForConfig(defaultSources, path);
                if (source is null) return null;
                if (cachedDefaults.TryGetValue(source.ConfigPath, out var cached))
                    return File.Exists(source.ConfigPath) ? cached : null;
                var document = TryLoadStoredMizDefaults(source);
                if (document is not null) cachedDefaults.Add(source.ConfigPath, document);
                return document;
            }

            foreach (var target in Selection)
            {
                token.ThrowIfCancellationRequested();
                try
                {
                    var path = target.LocalPath;
                    InstanceImportRemote? remoteImport = null;
                    if (target.Remote is { } remote)
                    {
                        var key = RemoteCredentials.Target(remote.Host, remote.Port, remote.UseHttps, remote.User);
                        if (!passwords.TryGetValue(key, out var password))
                        {
                            password = RemoteCredentials.Read(key) ?? _owner.PromptForText(
                                "Remote instance update", ManagerLocalization.Translate("Windows password for {0} on {1}", remote.User, remote.Host),
                                confirmText: "Continue", password: true, owner: owner);
                            passwords.Add(key, password);
                        }
                        if (string.IsNullOrEmpty(password))
                        {
                            Skipped.Add(ManagerLocalization.Translate("{0}: password entry cancelled.", target.Name));
                            continue;
                        }

                        var connection = new RemoteNodeConnection(remote.Host, remote.Port, remote.User, password, remote.SavedGames)
                            { UseHttps = remote.UseHttps };
                        InstanceImportDraft? previewDraft = null;
                        if (path is null)
                        {
                            var copy = await _readRemote(connection, remote.Profile, remote.File, token);
                            token.ThrowIfCancellationRequested();
                            path = RemoteDraft.Create(RemoteDraftsDirectory, connection, remote.Profile, remote.File, copy);
                            previewDraft = new InstanceImportDraft(path);
                            _previewDrafts.Add(previewDraft);
                        }
                        else RemoteDraft.Load(path, connection, remote.Profile, remote.File);
                        remoteImport = new InstanceImportRemote(target.Name, previewDraft,
                            (draftPath, cancellation) => _publishRemote(connection, draftPath, remote.Profile, remote.File, cancellation));
                    }

                    var plan = target.IsCurrent ? Current : await Task.Run(() => PrepareTarget(path!, target.Name, LoadPreviousDefaults), token);
                    plan.Remote = remoteImport;
                    if (target.IsCurrent) plan.ReviewedIdentity ??= MissionPathIdentity.Capture(plan.Current.Path);
                    plans.Add(plan);
                }
                catch (Exception ex) when (IsRemoteOperationError(ex) || ex is InvalidOperationException)
                {
                    Skipped.Add(target.Name + ": " + ex.Message);
                }
            }
            token.ThrowIfCancellationRequested();
            _batchPlans = plans;
        }

        private InstanceImportPlan PrepareTarget(string path, string name, Func<string, ConfigDocument?> loadPreviousDefaults)
        {
            var identity = MissionPathIdentity.Capture(path);
            if (!identity.Exists)
                throw new FileNotFoundException(ManagerLocalization.Translate("The matching config is missing."));
            var current = ConfigDocument.Load(path);
            var currentErrors = current.ValidateForImport(new List<string>());
            if (currentErrors.Count > 0) throw new InvalidOperationException(string.Join(Environment.NewLine, currentErrors.Take(8)));
            var plan = PrepareInstanceImport(current, CleanSource.CreateWorkingCopy(),
                loadPreviousDefaults(path), name);
            var errors = plan.Output.ValidateForImport(plan.Preview.ImportWarnings);
            if (errors.Count > 0) throw new InvalidOperationException(string.Join(Environment.NewLine, errors.Take(8)));
            identity.RequireUnchanged();
            plan.ReviewedIdentity = identity;
            return plan;
        }

        public void Dispose()
        {
            _preparationCts?.Dispose();
            foreach (var draft in _previewDrafts.Where(draft => !draft.Keep))
            {
                var directory = Path.GetDirectoryName(draft.Path)!;
                try
                {
                    File.Delete(draft.Path);
                    File.Delete(Path.Combine(directory, "remote-draft.json"));
                    Directory.Delete(directory);
                }
                catch (Exception ex) when (ex is IOException or UnauthorizedAccessException) { }
            }
        }
    }

    private IReadOnlyList<InstanceImportTarget>? PromptForInstanceImportTargets(Form owner, InstanceImportScope scope)
    {
        using var picker = new ManagerDialog(this, ManagerLocalization.Translate("Choose instances"))
        {
            ClientSize = FittedDialogClientSize(640, 440, 510, 340),
            MinimumSize = FittedDialogMinimumSize(510, 340),
            AutoScaleMode = AutoScaleMode.None,
            Font = GetConfigValueFont(.6f)
        };
        var layout = new TableLayoutPanel
        {
            Dock = DockStyle.Fill, ColumnCount = 1, RowCount = 4, Padding = new Padding(Zoomed(12))
        };
        layout.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        layout.RowStyles.Add(new RowStyle(SizeType.AutoSize));
        layout.RowStyles.Add(new RowStyle(SizeType.AutoSize));
        layout.RowStyles.Add(new RowStyle(SizeType.Percent, 100));
        layout.RowStyles.Add(new RowStyle(SizeType.AutoSize));
        picker.Controls.Add(layout);
        var description = new Label
        {
            Text = ManagerLocalization.Translate("Choose which {0} configs to update.",
                GetLocalizedConfigVariantLabel(scope.Current.Current.Path)),
            AutoSize = true, Dock = DockStyle.Top
        };
        layout.Controls.Add(description, 0, 0);

        var actions = new FlowLayoutPanel { AutoSize = true, Dock = DockStyle.Top };
        var selectAll = MakeImportDialogButton(ManagerLocalization.Translate("Select all"));
        var clear = MakeImportDialogButton(ManagerLocalization.Translate("Clear"));
        actions.Controls.Add(selectAll);
        actions.Controls.Add(clear);
        layout.Controls.Add(actions, 0, 1);

        var list = new ManagerCheckedListBox
        {
            AccessibleName = ManagerLocalization.Translate("Instances to update")
        };
        for (var index = 0; index < scope.Targets.Count; index++)
        {
            var target = scope.Targets[index];
            var label = target.Remote is null
                ? ManagerLocalization.Translate("{0} · Local", target.Name)
                : ManagerLocalization.Translate("{0} · Remote", target.Name);
            list.Items.Add(label, scope.Selection.Contains(target));
        }
        layout.Controls.Add(FrameManagerList(list), 0, 2);

        var footer = new FlowLayoutPanel
        {
            AutoSize = true, Dock = DockStyle.Top, FlowDirection = FlowDirection.RightToLeft
        };
        var preview = MakeImportDialogButton(ManagerLocalization.Translate("Preview selection"));
        preview.DialogResult = DialogResult.OK;
        preview.Enabled = list.CheckedItems.Count > 0;
        var cancel = MakeImportDialogButton(ManagerLocalization.Translate("Cancel"));
        cancel.DialogResult = DialogResult.Cancel;
        footer.Controls.Add(preview);
        footer.Controls.Add(cancel);
        layout.Controls.Add(footer, 0, 3);

        void CheckAll(bool value)
        {
            for (var index = 0; index < list.Items.Count; index++) list.SetItemChecked(index, value);
        }

        selectAll.Click += (_, _) => CheckAll(true);
        clear.Click += (_, _) => CheckAll(false);
        list.ItemCheck += (_, args) =>
        {
            var total = list.CheckedItems.Count;
            if (args.CurrentValue == CheckState.Checked) total--;
            if (args.NewValue == CheckState.Checked) total++;
            preview.Enabled = total > 0;
        };
        picker.AcceptButton = preview;
        picker.CancelButton = cancel;
        ApplyDialogChrome(picker);
        picker.ApplyCaption();
        if (picker.ShowDialog(owner) != DialogResult.OK) return null;
        return list.CheckedIndices.Cast<int>().Select(index => scope.Targets[index]).ToArray();
    }

    internal class ManagerDialog : Form
    {
        private int _edge;
        private int _radius;
        private int _captionHeight;
        private bool _canResize;
        private Panel? _body;
        private readonly int _zoom;

        internal ManagerDialog(int zoom) => _zoom = zoom;

        internal ManagerDialog(MainForm owner, string title, bool canMaximize = false)
            : this(owner._uiZoomPercent)
        {
            Text = title;
            StartPosition = FormStartPosition.CenterParent;
            MinimizeBox = false;
            MaximizeBox = canMaximize;
            if (SystemInformation.HighContrast) return;

            _canResize = true;
            _edge = owner.Zoomed(5);
            _radius = owner.Zoomed(7);
            _captionHeight = Math.Max(owner.Zoomed(34), owner.GetConfigValueFont(.6f).Height + owner.Zoomed(8));
            FormBorderStyle = FormBorderStyle.None;
            Padding = new Padding(_edge);
            SetStyle(ControlStyles.ResizeRedraw, true);
        }

        protected int Pixels(int value) => DialogPixels(value, _zoom);

        internal Control.ControlCollection BodyControls => _body?.Controls ?? Controls;

        internal Size BodySize
        {
            get => _body?.ClientSize ?? ClientSize;
            set => ClientSize = _body is null ? value : new Size(
                value.Width + _edge * 2, value.Height + _edge * 2 + _captionHeight);
        }

        protected override void OnLoad(EventArgs e)
        {
            ApplyCaption();
            base.OnLoad(e);
        }

        internal void ApplyCaption()
        {
            if (_body is not null || SystemInformation.HighContrast) return;
            var existingFrame = _edge != 0;
            var contentSize = ClientSize;
            var contentPadding = existingFrame ? Padding.Empty : Padding;
            var active = ActiveControl;
            var children = Controls.Cast<Control>().ToArray();
            SuspendLayout();
            if (!existingFrame)
            {
                _canResize = FormBorderStyle is FormBorderStyle.Sizable or FormBorderStyle.SizableToolWindow;
                _edge = Pixels(5);
                _radius = Pixels(7);
                _captionHeight = Math.Max(Pixels(34), Font.Height + Pixels(8));
                FormBorderStyle = FormBorderStyle.None;
                Padding = new Padding(_edge);
                SetStyle(ControlStyles.ResizeRedraw, true);
            }
            _body = new Panel
            {
                Dock = DockStyle.Fill, Margin = Padding.Empty, Padding = contentPadding,
                Size = contentSize, AutoSize = AutoSize, AutoSizeMode = AutoSizeMode.GrowAndShrink
            };
            _body.SuspendLayout();
            _body.Controls.AddRange(children);
            var chrome = new TableLayoutPanel
            {
                Dock = DockStyle.Fill, ColumnCount = 1, RowCount = 2,
                BackColor = MainBackground, AutoSize = AutoSize, AutoSizeMode = AutoSizeMode.GrowAndShrink
            };
            chrome.RowStyles.Add(new RowStyle(SizeType.Absolute, _captionHeight));
            chrome.RowStyles.Add(new RowStyle(SizeType.Percent, 100));
            var header = new Panel
            {
                Name = "ManagerDialogCaption", Dock = DockStyle.Fill,
                Margin = Padding.Empty, BackColor = EditorBackground
            };
            var title = new Label
            {
                Text = Text, Dock = DockStyle.Fill, TextAlign = ContentAlignment.MiddleLeft,
                AutoEllipsis = true, Padding = new Padding(_edge, 0, 0, 0)
            };
            TextChanged += (_, _) => title.Text = Text;
            header.Controls.Add(title);
            if (ControlBox && MaximizeBox)
            {
                var maximize = MakeCaptionButton("□", ManagerLocalization.Translate("Maximize"), ToggleMaximize);
                Resize += (_, _) =>
                {
                    var maximized = WindowState == FormWindowState.Maximized;
                    maximize.Text = maximized ? "❐" : "□";
                    maximize.AccessibleName = ManagerLocalization.Translate(maximized ? "Restore" : "Maximize");
                };
                header.Controls.Add(maximize);
            }
            if (ControlBox)
            {
                var close = MakeCaptionButton("×", ManagerLocalization.Translate("Close"), Close);
                header.Controls.Add(close);
            }
            header.MouseDown += DragCaption;
            title.MouseDown += DragCaption;
            chrome.Controls.Add(header, 0, 0);
            chrome.Controls.Add(_body, 0, 1);
            Controls.Add(chrome);
            if (!existingFrame && !AutoSize)
            {
                var area = Screen.FromControl(this).WorkingArea;
                BodySize = new Size(
                    Math.Min(contentSize.Width, Math.Max(1, area.Width - _edge * 2)),
                    Math.Min(contentSize.Height, Math.Max(1, area.Height - _edge * 2 - _captionHeight)));
            }
            _body.ResumeLayout(true);
            ResumeLayout(true);
            if (active is not null) ActiveControl = active;
            UpdateOutline();

            Button MakeCaptionButton(string text, string name, Action click)
            {
                var button = MakeButton(text, click);
                button.Name = "ManagerCaptionAction";
                button.AccessibleName = name;
                button.TabStop = false;
                button.Dock = DockStyle.Right;
                button.Width = _captionHeight;
                button.BackColor = EditorBackground;
                button.FlatAppearance.BorderColor = EditorBackground;
                return button;
            }
        }

        private void DragCaption(object? sender, MouseEventArgs args)
        {
            if (args.Button != MouseButtons.Left || sender is not Control control) return;
            control.Capture = false;
            SendZoomRedrawMessage(Handle, 0x00A1, new IntPtr(2), IntPtr.Zero);
        }

        private void ToggleMaximize()
        {
            MaximizedBounds = Screen.FromControl(this).WorkingArea;
            WindowState = WindowState == FormWindowState.Maximized ? FormWindowState.Normal : FormWindowState.Maximized;
        }

        protected override void OnSizeChanged(EventArgs e)
        {
            base.OnSizeChanged(e);
            UpdateOutline();
        }

        private void UpdateOutline()
        {
            if (_radius == 0 || Width < 2 || Height < 2) return;

            var previous = Region;
            using var outline = ConfigSearchSurface.RoundedRectangle(new RectangleF(0, 0, Width, Height), _radius);
            Region = WindowState == FormWindowState.Maximized ? null : new Region(outline);
            previous?.Dispose();
        }

        protected override void OnPaint(PaintEventArgs e)
        {
            base.OnPaint(e);
            if (_radius == 0 || WindowState != FormWindowState.Normal || Width < 2 || Height < 2) return;

            using var outline = ConfigSearchSurface.RoundedRectangle(new RectangleF(.5f, .5f, Width - 1, Height - 1), _radius);
            using var pen = new Pen(ControlBorderColor);
            e.Graphics.DrawPath(pen, outline);
        }

        protected override void WndProc(ref Message message)
        {
            const int nonClientHitTest = 0x0084;
            base.WndProc(ref message);
            if (!_canResize || _edge == 0 || message.Msg != nonClientHitTest || message.Result.ToInt32() != 1
                || WindowState != FormWindowState.Normal) return;

            var coordinates = message.LParam.ToInt64();
            var point = PointToClient(new Point(unchecked((short)coordinates), unchecked((short)(coordinates >> 16))));
            const int left = 10, right = 11, top = 12, topLeft = 13, topRight = 14;
            const int bottom = 15, bottomLeft = 16, bottomRight = 17;
            var horizontal = point.X < _edge ? left : point.X >= ClientSize.Width - _edge ? right : 1;
            var hit = point.Y < _edge ? horizontal switch { left => topLeft, right => topRight, _ => top }
                : point.Y >= ClientSize.Height - _edge ? horizontal switch { left => bottomLeft, right => bottomRight, _ => bottom }
                : horizontal;
            message.Result = new IntPtr(hit);
        }
    }

    private sealed class InstanceImportResult
    {
        public bool Cancelled { get; set; }
        public List<InstanceImportPlan> Updated { get; } = new();
        public List<InstanceImportPlan> RetainedRemoteDrafts { get; } = new();
        public List<string> Warnings { get; } = new();
        public List<string> Failed { get; } = new();
    }

    private async Task<InstanceImportResult> CommitInstanceImports(InstanceImportScope scope, string sourcePath,
        ExtractedMizConfig? extracted, IProgress<LoadingProgress>? progress = null, CancellationToken token = default)
    {
        return await CommitInstanceImportPlans(scope.Plans, scope.CleanSource, sourcePath, extracted, progress, token,
            createBackup: false);
    }

    private async Task<InstanceImportResult> CommitInstanceImportPlans(IReadOnlyList<InstanceImportPlan> plans,
        ConfigDocument cleanSource, string sourcePath, ExtractedMizConfig? extracted,
        IProgress<LoadingProgress>? progress = null, CancellationToken token = default, bool recordRelease = true, bool createBackup = true)
    {
        var result = new InstanceImportResult();
        var instanceNumber = 0;
        foreach (var plan in plans)
        {
            token.ThrowIfCancellationRequested();
            instanceNumber++;
            if (progress is not null)
            {
                progress.Report(new LoadingProgress(ManagerLocalization.Translate("Validating instance {0} of {1}…", instanceNumber, plans.Count), instanceNumber - 1, plans.Count));
                await Task.Delay(1);
            }
            ApplyInstanceImportChoices(plan);
            var errors = plan.Output.ValidateForImport(plan.Preview.ImportWarnings);
            if (errors.Count > 0)
                throw new InvalidOperationException(plan.Name + ": " + string.Join(Environment.NewLine, errors.Take(8)));
        }

        instanceNumber = 0;
        foreach (var plan in plans)
        {
            instanceNumber++;
            if (progress is not null)
            {
                progress.Report(new LoadingProgress(ManagerLocalization.Translate("Updating instance {0} of {1}: {2}…", instanceNumber, plans.Count, plan.Name), instanceNumber - 1, plans.Count));
                await Task.Delay(1);
            }
            if (token.IsCancellationRequested)
            {
                if (result.Updated.Count == 0 && result.Failed.Count == 0) token.ThrowIfCancellationRequested();
                result.Cancelled = true;
                break;
            }
            FileStream? newConfigReservation = null;
            var remoteDraftWritten = false;
            try
            {
                plan.ReviewedIdentity?.RequireUnchanged();
                if (plan.CreateMissing)
                {
                    if (!Directory.Exists(Path.GetDirectoryName(plan.Current.Path)))
                        throw new DirectoryNotFoundException(ManagerLocalization.Translate("The reviewed Config folder is unavailable."));
                    newConfigReservation = new FileStream(plan.Current.Path, FileMode.CreateNew,
                        FileAccess.ReadWrite, FileShare.Read | FileShare.Delete);
                }
                else if (createBackup && plan.Remote is null)
                    StoreConfigBackup(plan.Current.Path, sourcePath, _settings.ServerProfiles,
                        ConfigBackupsDirectory, ConfigBackupsIndexPath, extracted is null ? "config" : "miz");
                plan.Output.SaveImportedTo(plan.Current.Path, plan.Preview.ImportWarnings);
                if (plan.Remote is { } remote)
                {
                    if (remote.PreviewDraft is { } previewDraft) previewDraft.Keep = true;
                    remoteDraftWritten = true;
                    var outcome = await remote.Publish(plan.Current.Path, token);
                    if (!outcome.Verified) throw new IOException(outcome.Message);
                }
            }
            catch (Exception ex)
            {
                try
                {
                    if (newConfigReservation is not null && File.Exists(plan.Current.Path) && new FileInfo(plan.Current.Path).Length == 0)
                        File.Delete(plan.Current.Path);
                }
                catch (Exception cleanupError) when (cleanupError is IOException or UnauthorizedAccessException)
                {
                    result.Warnings.Add(ManagerLocalization.Translate("{0}: could not remove the empty Config reservation at {1}: {2}", plan.Name, plan.Current.Path, cleanupError.Message));
                }
                if (remoteDraftWritten) result.RetainedRemoteDrafts.Add(plan);
                result.Failed.Add(plan.Name + ": " + ex.Message + (remoteDraftWritten
                    ? Environment.NewLine + ManagerLocalization.Translate("Local draft: {0}", plan.Current.Path) : ""));
                continue;
            }
            finally { newConfigReservation?.Dispose(); }
            result.Updated.Add(plan);
            InvalidateMissionConfigHeaders(new[] { plan.Current.Path });
            result.Warnings.AddRange(plan.Preview.ImportWarnings.Select(warning => plan.Name + ": " + warning));
            try
            {
                RememberImportedNewMarkers(plan.Current.Path, CaptureImportedNewMarkers(plan.Preview));
                var markerWarning = PersistImportedBucketNewItems(plan.Current.Path, plan.Preview);
                if (markerWarning is not null) result.Warnings.Add(plan.Name + ": " + markerWarning);
                if (!TrySyncActivePresetFromLive(plan.Current.Path, out var presetName, out var presetError))
                    result.Warnings.Add(ManagerLocalization.Translate("{0}: active preset {1} could not be updated: {2}", plan.Name, presetName, presetError));
            }
            catch (Exception ex)
            {
                result.Warnings.Add(ManagerLocalization.Translate("{0}: config updated, but its review markers or preset could not be synchronized: {1}", plan.Name, ex.Message));
            }
            if (plan.Preview.DefaultedPlayerValues.Count > 0)
                result.Warnings.Add(ManagerLocalization.Translate("{0}: unsupported current values use source defaults: {1}",
                    plan.Name, string.Join(", ", plan.Preview.DefaultedPlayerValues.Select(item => item.Key))));
        }

        if (progress is not null)
        {
            progress.Report(new LoadingProgress(ManagerLocalization.Translate("Finishing instance updates…"), plans.Count, plans.Count));
            await Task.Delay(1);
        }
        if (result.Updated.Count > 0)
        {
            if (recordRelease) RecordImportedMissionRelease(cleanSource);
            try
            {
                var targets = result.Updated.Select(plan => plan.Current.Path).ToList();
                if (extracted is not null)
                    StoreMizDefaults(sourcePath, extracted, targetConfigPaths: targets);
                else
                    StoreConfigDefaults(sourcePath, targets, cleanSource);
            }
            catch (Exception ex)
            {
                result.Warnings.Add(ManagerLocalization.Translate("Configs were updated, but clean source defaults could not be stored: {0}", ex.Message));
            }
        }
        return result;
    }

    private async Task CompleteInstanceImports(InstanceImportScope scope, string sourcePath, ExtractedMizConfig? extracted,
        IProgress<LoadingProgress>? progress = null, CancellationToken token = default)
    {
        var result = await CommitInstanceImports(scope, sourcePath, extracted, progress, token);
        if (result.Updated.Contains(scope.Current) || result.RetainedRemoteDrafts.Contains(scope.Current))
        {
            UpdateSelectedInstanceConfigPath(scope.Current.Current.Path);
            if (result.RetainedRemoteDrafts.Contains(scope.Current))
                RememberImportedNewMarkers(scope.Current.Current.Path, CaptureImportedNewMarkers(scope.Current.Preview));
            LoadConfig(scope.Current.Current.Path);
        }
        var lines = new List<string>
        {
            ManagerLocalization.Translate("Updated {0} instance(s): {1}", result.Updated.Count, string.Join(", ", result.Updated.Select(plan => plan.Name)))
        };
        if (result.Cancelled) lines.Add(ManagerLocalization.Translate("The update was cancelled before it reached every selected instance."));
        if (scope.Skipped.Count > 0) lines.Add(ManagerLocalization.Translate("Skipped:") + Environment.NewLine + string.Join(Environment.NewLine, scope.Skipped));
        if (result.Failed.Count > 0) lines.Add(ManagerLocalization.Translate("Not updated:") + Environment.NewLine + string.Join(Environment.NewLine, result.Failed));
        if (result.Warnings.Count > 0) lines.Add(ManagerLocalization.Translate("Warnings:") + Environment.NewLine + string.Join(Environment.NewLine, result.Warnings));
        SetStatus(ManagerLocalization.Translate("Updated {0} instances from {1}.", result.Updated.Count, Path.GetFileName(sourcePath)));
        using var modal = _loadingScreen?.SuspendForModal();
        MessageBox.Show(this, string.Join(Environment.NewLine + Environment.NewLine, lines),
            ManagerLocalization.Translate("Instance update results"), MessageBoxButtons.OK,
            result.Failed.Count + result.Warnings.Count > 0 ? MessageBoxIcon.Warning : MessageBoxIcon.Information);
    }
}
