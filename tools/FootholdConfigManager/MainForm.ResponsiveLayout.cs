using System.Drawing;
using System.Windows.Forms;

namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    private TableLayoutPanel? _editorDuringWindowResize;

    private void HoldEditorWidthForWindowResize()
    {
        if (_editorDuringWindowResize is not null || _formHost.Controls.Count != 1 ||
            _formHost.Controls[0] is not TableLayoutPanel { Name: "EditorContent", Dock: DockStyle.Top } editor) return;

        _editorDuringWindowResize = editor;
        var bounds = editor.Bounds;
        _formHost.SuspendLayout();
        editor.SuspendLayout();
        try
        {
            // Leave the editor visible at its current width while the viewport follows the pointer.
            editor.Dock = DockStyle.None;
            editor.AutoSize = false;
            editor.Bounds = bounds;
        }
        finally { _formHost.ResumeLayout(false); }
    }

    private void ReflowEditorAfterWindowResize()
    {
        if (_editorDuringWindowResize is not { } editor) return;
        _editorDuringWindowResize = null;
        if (editor.IsDisposed) return;
        var scroll = _formHost.AutoScrollPosition;
        var attached = ReferenceEquals(editor.Parent, _formHost);
        _formHost.SuspendLayout();
        try
        {
            editor.Dock = DockStyle.Top;
            editor.AutoSize = true;
        }
        finally
        {
            editor.ResumeLayout(false);
            _formHost.ResumeLayout(false);
        }
        if (!attached) return;
        LayoutEditorContent(editor);
        EditorSection.RunLayoutPass(_formHost.PerformLayout);
        _formHost.AutoScrollPosition = new Point(-scroll.X, -scroll.Y);
        WeatherScrollHost.SynchronizeParent(_formHost);
    }

    private void ApplyInitialResponsiveZoom()
    {
        // Load runs after the restored target HWND has its monitor DPI, before startup view preparation.
        var workingArea = Screen.FromControl(this).WorkingArea;
        SetUiZoom(ResolveStartupZoomPercent(_settings.UiZoomUserSelected == true ? _settings.UiZoomPercent : 0, workingArea, DeviceDpi), persist: false);
        ApplyCategoryNavigationWidth();
    }

    internal static int ResolveStartupZoomPercent(int preferredZoomPercent, Rectangle workingArea, int monitorDpi)
    {
        if (preferredZoomPercent > 0) return Math.Clamp(preferredZoomPercent, 80, 130);
        // Zero requests automatic sizing; a manual choice always wins, including on a small monitor.
        // PerMonitorV2 work-area coordinates are pixels; compare their available height at 96 DPI.
        var logicalHeight = workingArea.Height * 96d / monitorDpi;
        return logicalHeight <= 1080 ? 80 : 100;
    }

    internal static int FindWorkingAreaIndexForBounds(Rectangle bounds, IReadOnlyList<Rectangle> workingAreas)
    {
        var selected = -1;
        long largestArea = 0;
        for (var index = 0; index < workingAreas.Count; index++)
        {
            var overlap = Rectangle.Intersect(bounds, workingAreas[index]);
            var area = (long)overlap.Width * overlap.Height;
            if (area <= largestArea) continue;
            largestArea = area;
            selected = index;
        }
        return selected;
    }

    private bool _categoryNavigationWidthMoving;

    private void InitializeCategoryNavigationWidth(SplitContainer split)
    {
        split.Cursor = Cursors.SizeWE;
        // Keep the resize cursor on the divider only. Both panels inherit it otherwise.
        split.Panel1.Cursor = Cursors.Default;
        split.Panel2.Cursor = Cursors.Default;

        void RefreshDividerHighlight()
        {
            if (!split.IsHandleCreated || split.Capture) return;
            split.BackColor = split.SplitterRectangle.Contains(split.PointToClient(MousePosition))
                ? InteractionHoverColor : BorderColor;
        }

        split.MouseEnter += (_, _) => split.BackColor = InteractionHoverColor;
        split.MouseLeave += (_, _) => { if (!split.Capture) split.BackColor = BorderColor; };
        split.SplitterMoving += (_, _) => _categoryNavigationWidthMoving = true;
        split.SplitterMoved += (_, _) =>
        {
            if (!_categoryNavigationWidthMoving || IsDisposed || Disposing) return;
            RefreshDividerHighlight();
            _categoryNavigationWidthMoving = false;
            var width = Math.Max(1, (int)Math.Round(split.SplitterDistance * UiZoomBaselinePercent / (double)_uiZoomPercent));
            if (_settings.CategoryNavigationWidth == width) return;
            _settings.CategoryNavigationWidth = width;
            SaveEditorLayoutPreferences();
        };
        split.KeyDown += (_, e) => { if (e.KeyCode == Keys.Escape) _categoryNavigationWidthMoving = false; };
        split.MouseCaptureChanged += (_, _) =>
        {
            RefreshDividerHighlight();
            if (!_categoryNavigationWidthMoving || split.Capture || !split.IsHandleCreated) return;
            // Mouse-up may release capture before SplitterMoved; clear a cancelled drag after that handoff.
            split.BeginInvoke((Action)(() => _categoryNavigationWidthMoving = false));
        };
    }

    private void ApplyCategoryNavigationWidth()
    {
        if (_mainSplit is null || _mainSplit.ClientSize.Width <
            _mainSplit.Panel1MinSize + _mainSplit.Panel2MinSize + _mainSplit.SplitterWidth) return;
        _categoryNavigationWidthMoving = false;
        // No saved preference keeps the original automatic sidebar sizing.
        var desiredWidth = Zoomed(_settings.CategoryNavigationWidth > 0 ? _settings.CategoryNavigationWidth
            : Screen.FromControl(this).Bounds.Height == 1080 ? 280 : 260);
        var maxWidth = _settings.CategoryNavigationWidth > 0
            ? _mainSplit.ClientSize.Width - _mainSplit.Panel2MinSize - _mainSplit.SplitterWidth
            : Math.Min(Math.Max(Zoomed(210), ClientSize.Width / 3),
                _mainSplit.ClientSize.Width - _mainSplit.Panel2MinSize - _mainSplit.SplitterWidth);
        var width = Math.Max(_mainSplit.Panel1MinSize, Math.Min(desiredWidth, maxWidth));
        if (_mainSplit.SplitterDistance != width) _mainSplit.SplitterDistance = width;
    }
}
