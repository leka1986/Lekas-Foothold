namespace FootholdConfigManager;

internal static class ControlTreeDisposer
{
    public static void Dispose(Control root, ToolTip toolTip)
    {
        ClearToolTips(root, toolTip);
        root.Parent?.Controls.Remove(root);
        root.Dispose();
    }

    private static void ClearToolTips(Control control, ToolTip toolTip)
    {
        if (toolTip is EditorHelpToolTip help) help.HideFor(control);
        toolTip.SetToolTip(control, null);
        foreach (Control child in control.Controls)
        {
            ClearToolTips(child, toolTip);
        }
    }
}

internal sealed class EditorHelpToolTip : ToolTip
{
    private Control? _owner;
    private string? _displayText;

    public EditorHelpToolTip()
    {
        OwnerDraw = true;
        Popup += (_, args) =>
        {
            var anchor = args.AssociatedControl;
            if (anchor is null) return;
            var text = _displayText ?? GetToolTip(anchor);
            var width = Math.Max(120, Math.Min(Screen.FromControl(anchor).WorkingArea.Width / 2, 520));
            var size = TextRenderer.MeasureText(text, anchor.Font, new Size(width, int.MaxValue),
                TextFormatFlags.WordBreak | TextFormatFlags.NoPrefix);
            args.ToolTipSize = new Size(size.Width + 16, size.Height + 12);
        };
        Draw += (_, args) =>
        {
            var (surface, ink, border) = MainForm.ManagerToolTipColors();
            using var fill = new SolidBrush(surface);
            using var line = new Pen(border);
            args.Graphics.FillRectangle(fill, args.Bounds);
            args.Graphics.DrawRectangle(line, args.Bounds.X, args.Bounds.Y, args.Bounds.Width - 1, args.Bounds.Height - 1);
            var textBounds = Rectangle.Inflate(args.Bounds, -8, -6);
            TextRenderer.DrawText(args.Graphics, args.ToolTipText, args.AssociatedControl?.Font ?? args.Font,
                textBounds, ink, TextFormatFlags.WordBreak | TextFormatFlags.NoPrefix);
        };
    }

    public void ShowFor(Control owner, string text)
    {
        if (!owner.IsHandleCreated || !owner.Visible || owner.Disposing) return;
        if (_owner is { } previous) HideFor(previous);
        _displayText = text;
        try { Show(text, owner, owner.Width + 6, 0, AutoPopDelay); }
        finally { _displayText = null; }
        _owner = owner;
        owner.VisibleChanged += OwnerVisibilityChanged;
        owner.HandleDestroyed += OwnerHandleDestroyed;
    }

    public void HideFor(Control owner)
    {
        if (!ReferenceEquals(_owner, owner)) return;
        ReleaseOwner();
        if (owner.IsHandleCreated && !owner.IsDisposed) Hide(owner);
        StopTimer();
    }

    private void OwnerVisibilityChanged(object? sender, EventArgs e)
    {
        if (sender is Control { Visible: false } owner) HideFor(owner);
    }

    private void OwnerHandleDestroyed(object? sender, EventArgs e)
    {
        if (!ReferenceEquals(_owner, sender)) return;
        ReleaseOwner();
        // The HWND is going away. Cancel the timer without asking WinForms to resolve it.
        StopTimer();
    }

    private void ReleaseOwner()
    {
        if (_owner is not { } owner) return;
        _owner = null;
        owner.VisibleChanged -= OwnerVisibilityChanged;
        owner.HandleDestroyed -= OwnerHandleDestroyed;
    }

    protected override void Dispose(bool disposing)
    {
        if (disposing) ReleaseOwner();
        base.Dispose(disposing);
    }
}
