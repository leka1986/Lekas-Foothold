namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    private static int DialogPixels(int value, int zoom) =>
        Math.Max(1, (int)Math.Ceiling(value * zoom / (double)UiZoomBaselinePercent));

    private sealed class ManagerDialogContext : IDisposable
    {
        private readonly MainForm? _manager;
        private readonly int _zoom;
        internal Font Font { get; }

        internal ManagerDialogContext(MainForm? manager)
        {
            _manager = manager;
            if (manager is not null)
            {
                _zoom = manager._uiZoomPercent;
                Font = manager.GetConfigValueFont(.6f);
            }
            else
            {
                var settings = RuntimeSettings.Load();
                _zoom = Math.Clamp(settings.UiZoomPercent, 80, 130);
                ApplyThemePalette(settings.DarkMode);
                Font = new Font("Segoe UI", BaseFontSize * _zoom / UiZoomBaselinePercent +
                    (.6f + EditorFontIncreasePoints) * _zoom / 100f);
            }
        }

        internal int Zoom => _zoom;
        internal int Pixels(int value) => DialogPixels(value, _zoom);
        internal Button Button(string text, int minimumWidth = 96) => MakeManagerDialogButton(text, minimumWidth, Font, _zoom);
        internal Rectangle WorkingArea(IWin32Window? owner) =>
            owner is Control control ? Screen.FromControl(control).WorkingArea
                : Screen.FromPoint(Cursor.Position).WorkingArea;

        internal void Apply(Form dialog)
        {
            if (_manager is not null) _manager.ApplyDialogChrome(dialog);
            else ApplyManagerDialogSurface(dialog, null);
            if (!SystemInformation.HighContrast) return;
            foreach (var control in EnumerateChildControls<Control>(dialog).Prepend(dialog))
            {
                control.BackColor = control is Button ? SystemColors.Control : SystemColors.Window;
                control.ForeColor = control is Button ? SystemColors.ControlText : SystemColors.WindowText;
                if (control is Button button)
                {
                    button.FlatAppearance.BorderColor = SystemColors.WindowFrame;
                    button.FlatAppearance.MouseOverBackColor = SystemColors.Highlight;
                    button.FlatAppearance.MouseDownBackColor = SystemColors.Highlight;
                }
            }
        }

        public void Dispose()
        {
            if (_manager is null) Font.Dispose();
        }
    }

    private static T RunManagerDialog<T>(IWin32Window? owner, Func<ManagerDialogContext, IWin32Window?, T> action)
    {
        if (owner is Control { IsDisposed: true } or Control { Disposing: true }) owner = null;
        var window = (owner as Control)?.FindForm();
        while (window is not null && window is not MainForm) window = window.Owner;
        var manager = window as MainForm;
        T Show()
        {
            using var context = new ManagerDialogContext(manager);
            return action(context, owner);
        }

        if (owner is Control { InvokeRequired: true } control) return control.Invoke(Show);
        if (Thread.CurrentThread.GetApartmentState() == ApartmentState.STA) return Show();
        var completion = new TaskCompletionSource<T>(TaskCreationOptions.RunContinuationsAsynchronously);
        var ui = new Thread(() =>
        {
            try { completion.SetResult(Show()); }
            catch (Exception error) { completion.SetException(error); }
        });
        ui.SetApartmentState(ApartmentState.STA);
        ui.Start();
        return completion.Task.GetAwaiter().GetResult();
    }
}
