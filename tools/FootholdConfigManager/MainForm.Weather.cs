namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    private WeatherWindow? _weatherWindow;
    private Panel? _weatherWorkspace;
    private Control? _configWorkspace;
    private bool _configZoomRefreshPending;
    [System.Runtime.InteropServices.DllImport("user32.dll", EntryPoint = "SendMessageW")]
    private static extern IntPtr SendZoomRedrawMessage(IntPtr window, uint message, IntPtr wParam, IntPtr lParam);

    private void ShowWeatherWindow()
    {
        if (_weatherWindow is { Visible: true })
        {
            _weatherWindow.LeaveWeather();
            return;
        }
        EnsureWeatherWindow();
        _configWorkspace!.Hide();
        _previewCommentsButton!.Visible = false;
        _weatherWindow!.ShowWorkspace();
        _weatherWindow.BringToFront();
        _weatherWindow.Select();
        LayoutPreviewFooter();
    }

    private void EnsureWeatherWindow()
    {
        if (_weatherWorkspace is null)
        {
            var root = _rootLayout!;
            _configWorkspace = root.GetControlFromPosition(0, 1)!;
            _weatherWorkspace = new Panel { Name = "ManagerWorkspace", Dock = DockStyle.Fill, Margin = _configWorkspace.Margin };
            var configLayouts = EnumerateChildControls<Panel>(_configWorkspace).Cast<Control>().Prepend(_configWorkspace).ToArray();
            foreach (var layout in configLayouts) layout.SuspendLayout();
            root.SuspendLayout();
            _weatherWorkspace.SuspendLayout();
            try
            {
                root.Controls.Remove(_configWorkspace);
                _weatherWorkspace.Controls.Add(_configWorkspace);
                root.Controls.Add(_weatherWorkspace, 0, 1);
            }
            finally
            {
                _weatherWorkspace.ResumeLayout(false);
                foreach (var layout in configLayouts.Reverse()) layout.ResumeLayout(false);
                EditorSection.RunLayoutPass(() =>
                {
                    root.ResumeLayout();
                    if (ReferenceEquals(_configWorkspace.Parent, _weatherWorkspace)) _configWorkspace.PerformLayout();
                });
            }
            FormClosing += (_, args) =>
            {
                if (_weatherWindow is { IsDisposed: false } && !_weatherWindow.SaveBeforeLeaving()) args.Cancel = true;
            };
        }
        if (_weatherWindow is null || _weatherWindow.IsDisposed)
        {
            var window = new WeatherWindow(this, _settings.MissionScriptingPath, Font, MakeButton, ApplyDialogChrome, _uiZoomPercent / 100f,
                () => FindEntry("Era")?.ValueText ?? (GetCurrentConfigFileName(_document) == RuntimeSettings.Ww2ConfigFileName ? "WW2" : null));
            window.ConfigureMizBrowsing(
                () => GetExistingInitialDirectory(_settings.LastMizDirectory) ?? (_document is null
                    ? RuntimeSettings.GetBestInitialDirectory() : Path.GetDirectoryName(_document.Path)!),
                path => { _settings.LastMizDirectory = Path.GetDirectoryName(path); _settings.Save(); });
            window.ConfigureExportDestination(() => FindCurrentInstanceProfile() is { } profile
                ? RuntimeSettings.ResolveMissionsDirectory(profile) : null);
            window.EmbedInManager(() => ShowConfigWorkspace());
            _weatherWindow = window;
            window.NamedProfilesChanged += RefreshCachedMissionProfiles;
            _weatherWorkspace.Controls.Add(window);
        }
    }

    internal async Task PrepareMissionSettingsAsync(IProgress<LoadingProgress> progress, CancellationToken cancellationToken)
    {
        cancellationToken.ThrowIfCancellationRequested();
        EnsureWeatherWindow();
        var window = _weatherWindow!;
        if (window.ViewsPrepared) return;
        var wasVisible = window.Visible;
        var configWasVisible = _configWorkspace!.Visible;
        try
        {
            progress.Report(new LoadingProgress(ManagerLocalization.Translate("Loading Mission settings…")));
            window.ShowWorkspace();
            await window.PrepareViewsAsync(cancellationToken);
            progress.Report(new LoadingProgress(ManagerLocalization.Translate("Mission settings ready"), 1, 1));
        }
        finally
        {
            if (!window.IsDisposed && !wasVisible) window.Hide();
            if (!IsDisposed && !Disposing && configWasVisible)
            {
                _configWorkspace.Show();
                _configWorkspace.BringToFront();
            }
        }
    }

    private void RefreshWeatherZoom()
    {
        if (_weatherWindow is not { IsDisposed: false }) return;
        _weatherWindow.ApplyUiZoom(_uiZoomPercent / 100f, deferGalleryLayout: true);
    }

    [System.Runtime.InteropServices.DllImport("user32.dll", ExactSpelling = true)]
    [return: System.Runtime.InteropServices.MarshalAs(System.Runtime.InteropServices.UnmanagedType.Bool)]
    private static extern bool RedrawWindow(IntPtr window, IntPtr updateRect, IntPtr updateRegion, uint flags);

    private void ShowConfigWorkspace(bool presentImmediately = true)
    {
        var config = _configWorkspace!;
        if (_configZoomRefreshPending)
        {
            RefreshCurrentView(invalidateCachedPanels: false);
            _configZoomRefreshPending = false;
        }

        EditorSection.RunLayoutPass(config.Show);
        config.BringToFront();
        _weatherWindow!.Hide();
        _previewCommentsButton!.Visible = false;
        LayoutPreviewFooter();

        // Present the cached controls together before returning to the message loop.
        const uint allChildren = 0x0080, updateNow = 0x0100;
        if (presentImmediately && config.IsHandleCreated)
            RedrawWindow(config.Handle, IntPtr.Zero, IntPtr.Zero, allChildren | updateNow);
    }
}
