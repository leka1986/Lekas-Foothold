#if !FOOTHOLD_USER_BUILD
using System.Diagnostics;

namespace FootholdConfigManager;

internal sealed class SignedReleaseDialog : MainForm.ManagerDialog
{
    private readonly ISignedReleaseService _service;
    private readonly string _projectDirectory;
    private readonly string _metadataJson;
    private readonly bool _persistJob;
    private readonly Func<SignedReleaseJob?> _loadLastJob;
    private readonly TextBox _versionBox = new() { Name = "ReleaseVersion", Text = "2.1.6" };
    private readonly TextBox _outputBox = new() { Name = "ReleaseOutput" };
    private readonly Label _stageLabel = new() { Name = "ReleaseStage", Text = ManagerLocalization.Translate("Check the one-time setup to get started."), AutoSize = true, Dock = DockStyle.Fill };
    private readonly Label _jobLabel = new() { Name = "ReleaseJob", AutoSize = true, Dock = DockStyle.Fill };
    private readonly TextBox _details = new() { Name = "ReleaseDetails", Multiline = true, ReadOnly = true, ScrollBars = ScrollBars.Vertical, Dock = DockStyle.Fill, Visible = false };
    private readonly LoadingIndicator _progress = new() { Name = "ReleaseProgress", Dock = DockStyle.Fill, Visible = false, AccessibleRole = AccessibleRole.ProgressBar };
    private readonly MainForm.PreviewButton _checkButton;
    private readonly MainForm.PreviewButton _buildButton;
    private readonly MainForm.PreviewButton _resumeButton;
    private readonly MainForm.PreviewButton _publishButton;
    private readonly Button _stopButton;
    private readonly Button _openBuildButton;
    private readonly Button _openFolderButton;
    private CancellationTokenSource? _operation;
    private SignedReleaseJob? _job;
    private bool _setupReady;
    private bool _closeAfterOperation;
    private bool _published;
    private bool _verifiedReady;
    private Font _headingFont;
    private string? _runUrl;

    internal SignedReleaseDialog(MainForm owner, string projectDirectory, string metadataJson,
        Func<string, MainForm.PreviewButton> makeActionButton,
        ISignedReleaseService? service = null, SignedReleaseJob? initialJob = null, Func<SignedReleaseJob?>? loadLastJob = null)
        : base(owner, ManagerLocalization.Translate("Build signed Manager release"), canMaximize: true)
    {
        MainForm.PreviewButton MakeButton(string text, string name)
        {
            var button = makeActionButton(text);
            button.Name = name;
            return button;
        }

        _projectDirectory = projectDirectory;
        _metadataJson = metadataJson;
        _service = service ?? new SignedReleaseService();
        _persistJob = service is null;
        _loadLastJob = loadLastJob ?? (_persistJob ? SignedReleaseService.LoadLastJob : () => null);
        Name = "SignedReleaseDialog";
        AutoScaleMode = AutoScaleMode.None;
        ShowInTaskbar = false;
        _outputBox.Text = Path.Combine(RuntimeSettings.SettingsDirectory, "Signed releases");

        var body = new TableLayoutPanel { Dock = DockStyle.Fill, ColumnCount = 1, RowCount = 2 };
        body.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        body.RowStyles.Add(new RowStyle(SizeType.Percent, 100));
        body.RowStyles.Add(new RowStyle(SizeType.AutoSize));
        Controls.Add(body);

        var scroll = new Panel { Name = "ReleaseScroll", Dock = DockStyle.Fill, AutoScroll = true, Margin = Padding.Empty };
        var root = new TableLayoutPanel
        {
            Name = "ReleaseLayout", Dock = DockStyle.Top, AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink,
            Padding = new Padding(Pixels(16)), ColumnCount = 1, RowCount = 9
        };
        for (var i = 0; i < root.RowCount; i++) root.RowStyles.Add(new RowStyle(SizeType.AutoSize));
        root.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        scroll.Controls.Add(root);
        body.Controls.Add(scroll, 0, 0);
        _headingFont = new Font(Font, FontStyle.Bold);
        var title = new Label { Text = ManagerLocalization.Translate("Build, approve, then publish"), AutoSize = true, Dock = DockStyle.Fill, Font = _headingFont, Margin = new Padding(0, 0, 0, Pixels(8)) };
        root.Controls.Add(title, 0, 0);
        var explanation = new Label
        {
            Text = ManagerLocalization.Translate("Build uploads only the Manager source and selected Designer settings to a new GitHub build branch. GitHub compiles and tests it; you approve signing in SignPath. Publishing the download is a separate step."),
            AutoSize = true, Dock = DockStyle.Fill, Margin = new Padding(0, 0, 0, Pixels(12))
        };
        root.Controls.Add(explanation, 0, 1);
        var inputs = new TableLayoutPanel
        {
            Dock = DockStyle.Fill, AutoSize = true, ColumnCount = 3, RowCount = 3,
            Margin = new Padding(0, 0, 0, Pixels(8))
        };
        var fieldMargin = new Padding(0, Pixels(4), 0, Pixels(4));
        void SetField(string label, TextBox input, int row, int columns)
        {
            inputs.Controls.Add(new Label
            {
                Text = label, AutoSize = true, Anchor = AnchorStyles.Left,
                Margin = new Padding(0, fieldMargin.Top, Pixels(12), fieldMargin.Bottom)
            }, 0, row);
            input.AccessibleName = label;
            input.Anchor = AnchorStyles.Left | AnchorStyles.Right;
            input.Margin = fieldMargin;
            inputs.Controls.Add(input, 1, row);
            inputs.SetColumnSpan(input, columns);
        }
        inputs.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
        inputs.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        inputs.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
        SetField(ManagerLocalization.Translate("Release version"), _versionBox, 0, 2);
        SetField(ManagerLocalization.Translate("Save signed EXE to"), _outputBox, 1, 1);
        var browse = MakeButton(ManagerLocalization.Translate("Browse…"), "BrowseReleaseOutput");
        browse.Click += (_, _) =>
        {
            using var chooser = new FolderBrowserDialog { Description = ManagerLocalization.Translate("Choose where to save the verified signed Manager EXE"), SelectedPath = _outputBox.Text, UseDescriptionForTitle = true };
            if (chooser.ShowDialog(this) == DialogResult.OK) _outputBox.Text = chooser.SelectedPath;
        };
        browse.Anchor = AnchorStyles.None;
        browse.Margin = new Padding(Pixels(8), fieldMargin.Top, 0, fieldMargin.Bottom);
        inputs.Controls.Add(browse, 2, 1);
        var sourcePath = new TextBox { Name = "ReleaseSource", Text = projectDirectory, ReadOnly = true };
        SetField(ManagerLocalization.Translate("Manager source"), sourcePath, 2, 2);
        root.Controls.Add(inputs, 0, 2);
        var actions = MakeFlow();
        _checkButton = MakeButton(ManagerLocalization.Translate("Check setup"), "CheckReleaseSetup");
        _buildButton = MakeButton(ManagerLocalization.Translate("Build signed release"), "StartSignedRelease");
        _resumeButton = MakeButton(ManagerLocalization.Translate("Resume last build"), "ResumeSignedRelease");
        _stopButton = MakeButton(ManagerLocalization.Translate("Stop watching"), "StopWatchingRelease");
        _checkButton.Click += async (_, _) => await CheckSetupAsync();
        _buildButton.Click += async (_, _) => await BuildReleaseAsync();
        _resumeButton.Click += async (_, _) => await ResumeReleaseAsync();
        _stopButton.Click += (_, _) => _operation?.Cancel();
        actions.Controls.AddRange(new Control[] { _checkButton, _buildButton, _resumeButton, _stopButton });
        root.Controls.Add(actions, 0, 3);
        _stageLabel.Margin = new Padding(0, Pixels(8), 0, Pixels(6));
        root.Controls.Add(_stageLabel, 0, 4);
        _progress.ClearProgress();
        _progress.Height = Pixels(7);
        _progress.Margin = new Padding(0, 0, 0, Pixels(8));
        root.Controls.Add(_progress, 0, 5);
        _details.Height = Pixels(115);
        root.Controls.Add(_details, 0, 6);
        _jobLabel.Margin = new Padding(0, Pixels(8), 0, Pixels(8));
        root.Controls.Add(_jobLabel, 0, 7);
        var links = MakeFlow();
        _openBuildButton = MakeButton(ManagerLocalization.Translate("Open build"), "OpenReleaseBuild");
        _openBuildButton.Click += (_, _) => OpenUrl(_runUrl);
        var signPath = MakeButton(ManagerLocalization.Translate("Approve in SignPath"), "OpenSignPathApproval");
        signPath.Click += (_, _) => OpenUrl("https://app.signpath.io/");
        _openFolderButton = MakeButton(ManagerLocalization.Translate("Open output folder"), "OpenReleaseOutput");
        _openFolderButton.Click += (_, _) =>
        {
            var folder = _job?.SignedExePath is { } file ? Path.GetDirectoryName(file)! : _outputBox.Text;
            if (Directory.Exists(folder)) Process.Start(new ProcessStartInfo(folder) { UseShellExecute = true });
        };
        var setupHelp = MakeButton(ManagerLocalization.Translate("Setup instructions"), "OpenReleaseSetup");
        setupHelp.Click += (_, _) =>
        {
            var guide = Path.Combine(_projectDirectory, "SIGNED_RELEASE_SETUP.md");
            _stageLabel.Text = ManagerLocalization.Translate("One-time setup instructions");
            _details.Text = File.Exists(guide) ? File.ReadAllText(guide) :
                string.Join(Environment.NewLine, new[]
                {
                    ManagerLocalization.Translate("1. Apply at {0} and wait for Foundation acceptance.", "https://signpath.org/apply"),
                    ManagerLocalization.Translate("2. Install {0} on the GitHub repository's default branch.", "foothold-manager-signed.yml"),
                    ManagerLocalization.Translate("3. Configure the SignPath project/trusted GitHub build, allowed release branches and manual approval."),
                    ManagerLocalization.Translate("4. Add the repository SignPath variables and {0} secret, then click Check setup.", "SIGNPATH_API_TOKEN"),
                    ManagerLocalization.Translate("Build requests do not publish the EXE download. A verified result enables Publish download.")
                });
        };
        links.Controls.AddRange(new Control[] { _openBuildButton, signPath, _openFolderButton, setupHelp });
        root.Controls.Add(links, 0, 8);
        var publication = MakeFlow(FlowDirection.RightToLeft);
        publication.Name = "ReleaseFooter";
        publication.Margin = Padding.Empty;
        publication.Padding = new Padding(Pixels(16), Pixels(8), Pixels(16), Pixels(12));
        _publishButton = MakeButton(ManagerLocalization.Translate("Publish download…"), "PublishSignedRelease");
        _publishButton.Click += async (_, _) =>
        {
            if (_job is null) return;
            if (MessageBox.Show(this, ManagerLocalization.Translate("Publish the verified signed Manager {0} EXE to the existing GitHub download folder?", _job.Version), ManagerLocalization.Translate("Publish Manager download"), MessageBoxButtons.OKCancel, MessageBoxIcon.Question) == DialogResult.OK)
                await PublishDownloadAsync();
        };
        var close = MakeButton(ManagerLocalization.Translate("Close"), "CloseSignedRelease");
        close.Click += (_, _) => Close();
        publication.Controls.AddRange(new Control[] { close, _publishButton });
        body.Controls.Add(publication, 0, 1);
        CancelButton = close;
        try { _job = initialJob ?? _loadLastJob(); }
        catch (Exception error) { AppendDetail(ManagerLocalization.Translate("Last build could not be restored: {0}", error.Message)); }
        if (_job is not null)
        {
            _versionBox.Text = _job.Version;
            _outputBox.Text = _job.OutputDirectory;
            if (_job.RunId > 0) _runUrl = BuildUrl(_job.RunId);
            _stageLabel.Text = ManagerLocalization.Translate("Last build restored. Resume to check its result.");
        }
        UpdateButtons();
        FontChanged += (_, _) =>
        {
            var previous = _headingFont;
            _headingFont = new Font(Font, FontStyle.Bold);
            title.Font = _headingFont;
            previous.Dispose();
        };
        void FitContent()
        {
            var available = Math.Max(Pixels(300), scroll.ClientSize.Width - SystemInformation.VerticalScrollBarWidth);
            explanation.MaximumSize = _stageLabel.MaximumSize = _jobLabel.MaximumSize =
                new Size(available - root.Padding.Horizontal, 0);
            root.MaximumSize = new Size(available, 0);
        }
        void ExpandToContent()
        {
            if (!Visible || WindowState != FormWindowState.Normal) return;
            FitContent();
            root.PerformLayout();
            scroll.PerformLayout();
            var overflow = root.Height - scroll.ClientSize.Height;
            if (overflow <= 0) return;

            var area = Screen.FromControl(this).WorkingArea;
            var expandedHeight = Math.Min(Height + overflow, area.Height);
            if (expandedHeight <= Height) return;
            Top = Math.Max(area.Top, Math.Min(Top, area.Bottom - expandedHeight));
            Height = expandedHeight;
        }

        _details.TextChanged += (_, _) =>
        {
            if (_details.TextLength == 0 || _details.Visible) return;
            _details.Visible = true;
            if (Visible) BeginInvoke(ExpandToContent);
        };
        // A saved-job error can write to the log before the dialog is shown.
        _details.Visible = _details.TextLength > 0;
        scroll.SizeChanged += (_, _) => FitContent();
        Shown += (_, _) => ExpandToContent();
        FitContent();
    }

    internal bool IsBusy => _operation is not null;
    internal bool CanPublish => _publishButton.Enabled;
    internal string StageText => _stageLabel.Text;
    internal string DetailsText => _details.Text;
    internal SignedReleaseJob? Job => _job;

    internal Task CheckSetupAsync() => RunOperationAsync(ManagerLocalization.Translate("Checking setup…"), async token =>
    {
        _setupReady = false;
        var setup = await _service.CheckSetupAsync(token);
        _setupReady = setup.Ready;
        SetStatus(setup.Message);
        if (setup.LatestVersion is { } latest && ManagerBuildInfo.TryParseReleaseVersion(_versionBox.Text, out var selected) && selected <= latest)
            _versionBox.Text = new Version(latest.Major, latest.Minor, checked(latest.Build + 1)).ToString(3);
    });

    internal Task BuildReleaseAsync() => RunOperationAsync(ManagerLocalization.Translate("Preparing release…"), async token =>
    {
        if (!ManagerBuildInfo.TryParseReleaseVersion(_versionBox.Text, out var version) || version <= new Version(2, 1, 5, 0))
            throw new InvalidOperationException(ManagerLocalization.Translate("Choose a numeric release version newer than 2.1.5, for example 2.1.6."));
        _job = null;
        _published = false;
        _verifiedReady = false;
        var request = new SignedReleaseRequest(_projectDirectory, _metadataJson, _versionBox.Text.Trim(), _outputBox.Text.Trim());
        _job = await _service.BuildAsync(request, CreateProgress(), token);
        AcceptResult();
    });

    internal Task ResumeReleaseAsync() => RunOperationAsync(ManagerLocalization.Translate("Checking last build…"), async token =>
    {
        if (_job is null) throw new InvalidOperationException(ManagerLocalization.Translate("There is no release build to resume."));
        _verifiedReady = false;
        _job = await _service.ResumeAsync(_job, CreateProgress(), token);
        AcceptResult();
    });

    // The explicit Publish button performs the confirmation; tests call this operation with a fake service.
    internal Task PublishDownloadAsync() => RunOperationAsync(ManagerLocalization.Translate("Publishing verified download…"), async token =>
    {
        if (!_verifiedReady || _job?.SignedExePath is null || _job.SignedSha256 is null || _published)
            throw new InvalidOperationException(ManagerLocalization.Translate("Build and verify a signed EXE before publishing it."));
        await _service.PublishAsync(_job, CreateProgress(), token);
        _published = true;
        SetStatus(ManagerLocalization.Translate("Published Manager {0}. Players can discover it through the existing update check.", _job.Version));
    });

    private async Task RunOperationAsync(string status, Func<CancellationToken, Task> operation)
    {
        if (IsBusy || IsDisposed) return;
        using var cancellation = new CancellationTokenSource();
        _operation = cancellation;
        SetStatus(status);
        _progress.Report(new LoadingProgress(status));
        UpdateButtons();
        try { await operation(cancellation.Token); }
        catch (OperationCanceledException) when (cancellation.IsCancellationRequested)
        {
            RestoreSavedJob();
            SetStatus(ManagerLocalization.Translate("Stopped watching. A build already started on GitHub can continue; use Resume last build."));
        }
        catch (Exception error)
        {
            RestoreSavedJob();
            SetStatus(error.Message);
        }
        finally
        {
            _operation = null;
            if (!IsDisposed)
            {
                _progress.ClearProgress();
                UpdateButtons();
                if (_closeAfterOperation) Close();
            }
        }
    }

    private void RestoreSavedJob()
    {
        _verifiedReady = false;
        try
        {
            _job = _loadLastJob() ?? _job;
            if (_job is { RunId: > 0 }) _runUrl = BuildUrl(_job.RunId);
        }
        catch (Exception error) { AppendDetail(ManagerLocalization.Translate("Last build status could not be restored: {0}", error.Message)); }
    }

    private IProgress<SignedReleaseProgress> CreateProgress()
    {
        var operation = _operation;
        return new Progress<SignedReleaseProgress>(value =>
        {
            if (IsDisposed || Disposing || !ReferenceEquals(_operation, operation) || operation is null) return;
            if (value.RunUrl is { } url) _runUrl = url;
            var stage = value.Stage switch
            {
                "setup" => ManagerLocalization.Translate("setup"),
                "snapshot" => ManagerLocalization.Translate("snapshot"),
                "upload" => ManagerLocalization.Translate("upload"),
                "dispatch" => ManagerLocalization.Translate("dispatch"),
                "queued" => ManagerLocalization.Translate("queued"),
                "building" => ManagerLocalization.Translate("building"),
                "signing" => ManagerLocalization.Translate("signing"),
                "download" => ManagerLocalization.Translate("download"),
                "verify" => ManagerLocalization.Translate("verify"),
                "ready" => ManagerLocalization.Translate("ready"),
                "publish" => ManagerLocalization.Translate("publish"),
                "published" => ManagerLocalization.Translate("published"),
                _ => value.Stage
            };
            SetStatus(ManagerLocalization.Translate("{0}: {1}", stage, value.Message));
            UpdateButtons();
        });
    }

    private void AcceptResult()
    {
        if (_job is null) throw new InvalidOperationException(ManagerLocalization.Translate("GitHub did not return a release build."));
        _verifiedReady = _job.SignedExePath is not null && _job.SignedSha256 is not null;
        if (_persistJob) SignedReleaseService.SaveLastJob(_job);
        if (_job.RunId > 0) _runUrl = BuildUrl(_job.RunId);
        SetStatus(_job.SignedExePath is null ? ManagerLocalization.Translate("Build saved. Resume to check its result.") : ManagerLocalization.Translate("Signed EXE verified and ready. Try it before publishing the download."));
    }

    private void SetStatus(string status)
    {
        if (IsDisposed) return;
        _stageLabel.Text = status;
        AppendDetail(status);
    }

    private void AppendDetail(string text)
    {
        if (IsDisposed) return;
        if (_details.TextLength > 24000) _details.Text = _details.Text[^12000..];
        _details.AppendText((_details.TextLength == 0 ? "" : Environment.NewLine) + text);
    }

    private void UpdateButtons()
    {
        var busy = IsBusy;
        _checkButton.Enabled = !busy;
        _buildButton.Enabled = !busy && _setupReady;
        _resumeButton.Enabled = !busy && _job is not null;
        _publishButton.Enabled = !busy && _verifiedReady && !_published && _job?.SignedExePath is not null && _job.SignedSha256 is not null;
        _stopButton.Enabled = busy;
        _progress.Visible = busy;
        _publishButton.ActionEmphasis = _publishButton.Enabled;
        _resumeButton.ActionEmphasis = _resumeButton.Enabled && !_publishButton.Enabled && !_verifiedReady;
        _buildButton.ActionEmphasis = _buildButton.Enabled && !_publishButton.ActionEmphasis && !_resumeButton.ActionEmphasis;
        _checkButton.ActionEmphasis = _checkButton.Enabled && !_publishButton.ActionEmphasis
            && !_resumeButton.ActionEmphasis && !_buildButton.ActionEmphasis;
        _versionBox.ReadOnly = _outputBox.ReadOnly = busy;
        _openBuildButton.Enabled = _runUrl is not null;
        _openFolderButton.Enabled = _job?.SignedExePath is not null;
        _jobLabel.Text = _job is null ? ManagerLocalization.Translate("No download is published by Build signed release.") : _job.RunId > 0
            ? ManagerLocalization.Translate("Manager {0} · {1} · GitHub run {2}", _job.Version, _job.CommitSha[..Math.Min(12, _job.CommitSha.Length)], _job.RunId)
            : ManagerLocalization.Translate("Manager {0} · {1}", _job.Version, _job.CommitSha[..Math.Min(12, _job.CommitSha.Length)]);
    }

    protected override void OnFormClosing(FormClosingEventArgs e)
    {
        if (IsBusy)
        {
            _closeAfterOperation = true;
            _operation!.Cancel();
            e.Cancel = true;
            SetStatus(ManagerLocalization.Translate("Stopping local work before closing…"));
        }
        base.OnFormClosing(e);
    }

    protected override void Dispose(bool disposing)
    {
        if (disposing)
        {
            _operation?.Cancel();
            _headingFont.Dispose();
        }
        base.Dispose(disposing);
    }

    private void OpenUrl(string? value)
    {
        if (value is null || !Uri.TryCreate(value, UriKind.Absolute, out var uri) || uri.Scheme != "https" ||
            !(uri.Host == "app.signpath.io" || uri.Host == "signpath.org" ||
              uri.Host == "github.com" && uri.AbsolutePath.StartsWith("/leka1986/Lekas-Foothold/actions/runs/", StringComparison.Ordinal)))
        {
            SetStatus(ManagerLocalization.Translate("No verified build link is available yet."));
            return;
        }
        Process.Start(new ProcessStartInfo(uri.AbsoluteUri) { UseShellExecute = true });
    }

    private static string BuildUrl(long runId) => "https://github.com/leka1986/Lekas-Foothold/actions/runs/" + runId;
    private FlowLayoutPanel MakeFlow(FlowDirection direction = FlowDirection.LeftToRight) => new()
    {
        Dock = DockStyle.Fill, AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink,
        FlowDirection = direction, WrapContents = true, Margin = new Padding(0, Pixels(5), 0, Pixels(5))
    };
}
#endif