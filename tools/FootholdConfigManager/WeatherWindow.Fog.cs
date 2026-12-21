using System.Globalization;

namespace FootholdConfigManager;

internal sealed partial class WeatherWindow
{
    private const int FogPointSpacing = 20 * 60;
    private const int FogElapsedWidth = 185;
    private readonly List<WeatherFogFrame> _fogFrames = [new()];
    private readonly Dictionary<WeatherFogFrame, Button> _fogKeyButtons = new();
    private WeatherFogFrame _selectedFogFrame = null!;
    private bool _fogInFeet;
    private bool _renderingFog;
    private bool _fogNarrow;
    private bool _sizingFogEditor;
    private int _fogModeIndex;
    private ComboBox _fogMode = null!;
    private TableLayoutPanel _fogPanel = null!;
    private TableLayoutPanel _fogHeader = null!;
    private TableLayoutPanel _fogFields = null!;
    private TableLayoutPanel _fogEditor = null!;
    private TableLayoutPanel _fogSchedule = null!;
    private FlowLayoutPanel _fogKeys = null!;
    private Control _fogViewport = null!;
    private Panel _fogViewportContent = null!;
    private Label _fogElapsedHeading = null!;
    private TextBox _fogElapsed = null!;
    private Label _fogMissionClock = null!;
    private Label _fogError = null!;
    private Button _fogAdd = null!;
    private Button _fogRemove = null!;
    private FogDistanceEntry _fogVisibility = null!;
    private FogDistanceEntry _fogThickness = null!;
    private Color _fogLine;
    private Color _fogAccent;
    private Color _fogSelectedText;
    private Color _fogButtonSurface;
    private Color _fogSelectedSurface;

    private sealed record FogDistanceEntry(Label Heading, TextBox Text, Label Unit, TrackBar Slider, double MaximumMetres, Func<string> Caption);

    private Control BuildFog()
    {
        _fogMode = Choice("WeatherFog", false, () => ManagerLocalization.Translate("Off"),
            () => ManagerLocalization.Translate("Automatic"), () => ManagerLocalization.Translate("Manual"));
        BindAccessibleName(_fogMode, () => ManagerLocalization.Translate("Fog") + " · " + ManagerLocalization.Translate("Mode"));
        _fogMode.Margin = Padding.Empty;
        _fogPanel = FogLayout(1);
        _fogPanel.Name = "WeatherFogPanel";
        _fogPanel.Padding = new Padding(1);
        _fogPanel.Margin = new Padding(W(8), W(6), W(8), W(12));
        _fogPanel.Paint += (_, e) =>
        {
            using var pen = new Pen(_fogLine);
            e.Graphics.DrawRectangle(pen, 0, 0, _fogPanel.Width - 1, _fogPanel.Height - 1);
        };

        _fogHeader = FogLayout(2);
        _fogHeader.Padding = new Padding(W(13), W(9), W(13), W(9));
        _fogHeader.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        _fogHeader.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, W(150)));
        _fogHeader.Controls.Add(FogLabel(() => ManagerLocalization.Translate("Fog"), _boldFont), 0, 0);
        _fogHeader.Controls.Add(_fogMode, 1, 0);
        _fogPanel.Controls.Add(_fogHeader, 0, 0);

        _fogFields = FogLayout(1);
        _fogEditor = FogLayout(5);
        _fogEditor.AutoSize = false;
        _fogEditor.Height = W(126);
        _fogEditor.RowCount = 3;
        _fogEditor.Padding = new Padding(W(13), W(12), W(13), W(10));
        _fogEditor.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, W(FogElapsedWidth)));
        _fogEditor.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 50));
        _fogEditor.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, W(29)));
        _fogEditor.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 50));
        _fogEditor.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, W(29)));

        _fogElapsed = FogTextBox("WeatherFogElapsed", () => ManagerLocalization.Translate("After mission start (HH:mm:ss)"));
        _fogMissionClock = FogLabel(() => "", _captionFont);
        _fogMissionClock.Name = "WeatherFogMissionClock";
        _fogElapsedHeading = AddFogColumnHeading(0, 1, () => ManagerLocalization.Translate("After mission start"));
        _fogElapsed.Margin = new Padding(0, 0, W(10), 0);
        _fogEditor.Controls.Add(_fogElapsed, 0, 1);
        _fogMissionClock.Margin = new Padding(0, W(5), W(10), 0);
        _fogMissionClock.Anchor = AnchorStyles.Top | AnchorStyles.Left;
        _fogEditor.Controls.Add(_fogMissionClock, 0, 2);

        _fogVisibility = AddFogDistance(1, "Visibility", WeatherSettings.MaxFogVisibilityMeters,
            () => ManagerLocalization.Translate("Visibility"), () => ManagerLocalization.Translate("Fog visibility"));
        _fogThickness = AddFogDistance(3, "Thickness", WeatherSettings.MaxFogThicknessMeters,
            () => ManagerLocalization.Translate("Thickness"), () => ManagerLocalization.Translate("Fog thickness"));
        _fogFields.Controls.Add(_fogEditor, 0, 0);

        _fogSchedule = FogLayout(1);
        _fogSchedule.Padding = new Padding(W(13), W(9), W(13), W(11));
        _fogSchedule.Controls.Add(FogLabel(() => ManagerLocalization.Translate("Fog points"), _boldFont), 0, 0);
        _fogKeys = FogFlow();
        _fogSchedule.Controls.Add(_fogKeys, 0, 1);
        var actions = FogFlow();
        _fogAdd = FogButton("", AddFogPoint, "WeatherFogAdd");
        BindText(_fogAdd, () => "+ " + ManagerLocalization.Translate("Add fog point"));
        _fogRemove = FogButton("", RemoveFogPoint, "WeatherFogRemove");
        var removeInset = Math.Max(22, W(22));
        _fogRemove.Padding = new Padding(removeInset, 0, removeInset, 0);
        BindText(_fogRemove, () => ManagerLocalization.Translate("Remove selected"));
        actions.Controls.AddRange([_fogAdd, _fogRemove]);
        _fogSchedule.Controls.Add(actions, 0, 2);
        _fogError = new Label { Name = "WeatherFogError", AutoSize = true, UseMnemonic = false,
            Font = _captionFont, Margin = new Padding(0, W(5), 0, 0), Visible = false };
        _fogSchedule.Controls.Add(_fogError, 0, 3);
        _fogFields.Controls.Add(_fogSchedule, 0, 1);
        _fogPanel.Controls.Add(_fogFields, 0, 1);
        _fogSchedule.ClientSizeChanged += (_, _) => FitFogLabel(_fogError, _fogSchedule.ClientSize.Width - _fogSchedule.Padding.Horizontal);
        _fogEditor.Layout += (_, _) => FitFogEditorHeight();
        _fogEditor.VisibleChanged += (_, _) => FitFogEditorHeight();
        _fogHeader.Paint += PaintFogDivider;
        _fogEditor.Paint += PaintFogDivider;
        _fogMode.SelectedIndexChanged += (_, _) => FogModeChanged();
        BindLanguage(RefreshFogClock);
        _selectedFogFrame = _fogFrames[0];
        RenderFogInputs();
        RenderFogKeys();
        return _fogPanel;
    }

    private void FitFogEditorHeight()
    {
        var width = _fogEditor.ClientSize.Width - _fogEditor.Padding.Horizontal;
        if (_sizingFogEditor || width <= 0 || !_fogEditor.Visible) return;
        _sizingFogEditor = true;
        try
        {
            var visibilityUnitWidth = (int)_fogEditor.ColumnStyles[2].Width;
            var thicknessUnitWidth = (int)_fogEditor.ColumnStyles[4].Width;
            var editWidth = Math.Max(0, width - visibilityUnitWidth - thicknessUnitWidth);
            var elapsedColumn = _fogNarrow ? 0 : Math.Min(W(FogElapsedWidth), editWidth / 3);
            if (_fogEditor.ColumnStyles[0].Width != elapsedColumn) _fogEditor.ColumnStyles[0].Width = elapsedColumn;
            var timeWidth = _fogNarrow ? width : elapsedColumn - W(10);
            var distanceWidth = (editWidth - elapsedColumn) / 2;
            FitFogLabel(_fogElapsedHeading, timeWidth);
            FitFogLabel(_fogMissionClock, timeWidth);
            FitFogLabel(_fogVisibility.Heading, distanceWidth + visibilityUnitWidth);
            FitFogLabel(_fogThickness.Heading, distanceWidth + thicknessUnitWidth);

            // Measure the rows at their visible width so resizing out of the stacked
            // layout cannot retain the old preferred height in WinForms' table cache.
            Span<int> heights = stackalloc int[6];
            heights.Clear();
            foreach (Control child in _fogEditor.Controls)
            {
                var row = _fogEditor.GetRow(child);
                if ((uint)row >= (uint)heights.Length) continue;
                var height = child.AutoSize ? child.GetPreferredSize(child.MaximumSize).Height : child.Height;
                heights[row] = Math.Max(heights[row], height + child.Margin.Vertical);
            }
            var rows = _fogEditor.RowStyles;
            var count = _fogEditor.RowCount;
            while (rows.Count > count) rows.RemoveAt(rows.Count - 1);
            var total = _fogEditor.Padding.Vertical;
            for (var i = 0; i < count; i++)
            {
                total += heights[i];
                if (i == rows.Count) rows.Add(new RowStyle(SizeType.Absolute, heights[i]));
                else if (rows[i].Height != heights[i]) rows[i].Height = heights[i];
            }
            if (_fogEditor.Height != total) _fogEditor.Height = total;
        }
        finally { _sizingFogEditor = false; }
    }

    private void FitFogViewport()
    {
        var margin = _fogPanel.Margin;
        var field = _turbulence.Parent?.Parent as WeatherInputFrame;
        if (field is { Width: > 0 })
        {
            var left = 0;
            for (Control control = field; control != _atmosphereSection; control = control.Parent!)
                left += control.Left;
            margin.Left = left;
            if (_fogPanel.Margin != margin) _fogPanel.Margin = margin;
        }

        var width = _fogViewport.ClientSize.Width - _fogViewportContent.Padding.Right
            - _atmosphereSection.Margin.Horizontal - margin.Horizontal;
        if (field is { Width: > 0 }) width = Math.Min(width, field.Width);
        if (width <= 0) return;
        var bounds = new Size(width, 0);
        if (_fogPanel.MaximumSize != bounds) _fogPanel.MaximumSize = bounds;
        var narrow = width < W(395);
        var modeWidth = W(narrow ? 130 : 150);
        if (_fogHeader.ColumnStyles[1].Width != modeWidth) _fogHeader.ColumnStyles[1].Width = modeWidth;
        if (narrow == _fogNarrow) return;
        _fogNarrow = narrow;
        _fogEditor.SuspendLayout();
        try
        {
            Move(_fogElapsedHeading, 0, 0, narrow ? 5 : 1);
            Move(FogInputFrame(_fogElapsed), 0, 1, narrow ? 5 : 1);
            FogInputFrame(_fogElapsed).Margin = new Padding(0, 0, narrow ? 0 : W(10), 0);
            Move(_fogMissionClock, 0, 2, narrow ? 5 : 1);
            if (narrow)
                _fogMissionClock.Margin = new Padding(0, W(4), 0, W(10));
            else
                _fogMissionClock.Margin = new Padding(0, W(5), W(10), 0);
            MoveDistance(_fogVisibility, 1);
            MoveDistance(_fogThickness, 3);
            _fogEditor.RowCount = narrow ? 6 : 3;
        }
        finally { _fogEditor.ResumeLayout(); }

        void MoveDistance(FogDistanceEntry entry, int column)
        {
            var firstRow = narrow ? 3 : 0;
            Move(entry.Heading, column, firstRow, 2);
            Move(FogInputFrame(entry.Text), column, firstRow + 1, 1);
            Move(entry.Unit, column + 1, firstRow + 1, 1);
            Move(entry.Slider, column, firstRow + 2, 2);
        }

        void Move(Control control, int column, int row, int span)
        {
            _fogEditor.SetCellPosition(control, new TableLayoutPanelCellPosition(column, row));
            _fogEditor.SetColumnSpan(control, span);
        }

        static Control FogInputFrame(TextBox text) => text.Parent?.Parent is WeatherInputFrame frame ? frame : text;
    }

    private static TableLayoutPanel FogLayout(int columns)
    {
        var panel = new TableLayoutPanel
        {
            Dock = DockStyle.Top, AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink,
            ColumnCount = columns, Margin = Padding.Empty
        };
        if (columns == 1) panel.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        return panel;
    }

    private FlowLayoutPanel FogFlow()
    {
        var flow = new FlowLayoutPanel { Dock = DockStyle.Top, Height = W(34), Margin = new Padding(0, W(5), 0, 0) };
        flow.Layout += (_, _) =>
        {
            if (flow.ClientSize.Width <= 0) return;
            var height = flow.GetPreferredSize(new Size(flow.ClientSize.Width, 0)).Height;
            if (flow.Height != height) flow.Height = height;
        };
        return flow;
    }

    private Label FogLabel(Func<string> text, Font? font = null) => BindText(new Label
    {
        AutoSize = true, UseMnemonic = false, Font = font ?? Font, Anchor = AnchorStyles.Left,
        Margin = Padding.Empty
    }, text);

    private static void FitFogLabel(Label label, int width)
    {
        if (width <= 0) return;
        var limit = new Size(width, 0);
        if (label.MaximumSize != limit) label.MaximumSize = limit;
    }

    private Label AddFogColumnHeading(int column, int span, Func<string> text)
    {
        var heading = FogLabel(text);
        heading.Anchor = AnchorStyles.Left | AnchorStyles.Bottom;
        heading.Margin = new Padding(0, 0, 0, W(6));
        _fogEditor.Controls.Add(heading, column, 0);
        if (span > 1) _fogEditor.SetColumnSpan(heading, span);
        return heading;
    }

    private TextBox FogTextBox(string name, Func<string> caption)
    {
        var text = new TextBox { Name = name, Dock = DockStyle.Top, Margin = Padding.Empty,
            Font = WeatherValueFont, BorderStyle = BorderStyle.None };
        BindAccessibleName(text, caption);
        text.Validated += (_, _) =>
        {
            if (!_updating && _fogMode.SelectedIndex == 2) TryCommitFogInputs();
        };
        text.KeyDown += (_, e) =>
        {
            if (e.KeyCode is not (Keys.Enter or Keys.Escape)) return;
            e.SuppressKeyPress = true;
            if (e.KeyCode == Keys.Escape) RenderFogInputs();
            else TryCommitFogInputs();
        };
        return text;
    }

    private FogDistanceEntry AddFogDistance(int column, string name, double maximum, Func<string> label, Func<string> caption)
    {
        var heading = AddFogColumnHeading(column, 2, label);
        var text = FogTextBox("WeatherFog" + name, caption);
        var unit = FogLabel(() => _fogInFeet ? "ft" : "m", _captionFont);
        unit.Margin = new Padding(W(5), 0, 0, 0);
        var slider = new TrackBar { Name = "WeatherFog" + name + "Slider", Dock = DockStyle.Top,
            AutoSize = false, Height = W(26), TickStyle = TickStyle.None, Margin = new Padding(0, W(3), column == 1 ? W(9) : 0, 0) };
        BindAccessibleName(slider, caption);
        var entry = new FogDistanceEntry(heading, text, unit, slider, maximum, caption);
        slider.ValueChanged += (_, _) =>
        {
            if (_renderingFog) return;
            text.Text = slider.Value.ToString(CultureInfo.CurrentCulture);
            if (!slider.Capture) TryCommitFogInputs();
        };
        slider.MouseCaptureChanged += (_, _) =>
        {
            if (!_renderingFog && !slider.Capture) TryCommitFogInputs();
        };
        _fogEditor.Controls.Add(text, column, 1);
        _fogEditor.Controls.Add(unit, column + 1, 1);
        _fogEditor.Controls.Add(slider, column, 2);
        _fogEditor.SetColumnSpan(slider, 2);
        return entry;
    }

    private Button FogButton(string text, Action action, string name)
    {
        var button = Button(text, action, name);
        button.AutoSize = true;
        button.AutoSizeMode = AutoSizeMode.GrowAndShrink;
        button.MinimumSize = new Size(W(68), W(32));
        button.Margin = new Padding(0, 0, W(7), W(2));
        button.Padding = new Padding(W(9), 0, W(9), 0);
        button.UseMnemonic = false;
        button.Font = WeatherValueFont;
        return button;
    }

    private void PaintFogDivider(object? sender, PaintEventArgs e)
    {
        var control = (Control)sender!;
        using var pen = new Pen(_fogLine);
        e.Graphics.DrawLine(pen, 0, control.Height - 1, control.Width, control.Height - 1);
    }

    private void FogModeChanged()
    {
        if (!_updating && _fogModeIndex == 2 && _fogMode.SelectedIndex != 2 && !TryCommitFogInputs())
        {
            _updating = true;
            try { _fogMode.SelectedIndex = 2; }
            finally { _updating = false; }
            return;
        }
        _fogModeIndex = _fogMode.SelectedIndex;
        RefreshOptionVisibility();
        OptionsChanged();
    }

    private bool ApplyFogUnit()
    {
        var inFeet = _baseUnit.SelectedIndex == 0;
        if (inFeet == _fogInFeet) return true;
        if (_fogMode.SelectedIndex == 2 && !TryCommitFogInputs())
        {
            _updating = true;
            try { _baseUnit.SelectedIndex = _fogInFeet ? 0 : 1; }
            finally { _updating = false; }
            return false;
        }
        _fogInFeet = inFeet;
        RenderFogInputs();
        return true;
    }

    private void LoadFogFrames(IEnumerable<WeatherFogFrame> frames)
    {
        _fogFrames.Clear();
        _fogFrames.AddRange(frames.Select(CopyFogFrame));
        if (_fogFrames.Count == 0) _fogFrames.Add(new WeatherFogFrame());
        _selectedFogFrame = _fogFrames[0];
        RenderFogInputs();
        RenderFogKeys();
    }

    private static WeatherFogFrame CopyFogFrame(WeatherFogFrame frame) => new()
    {
        TimeSeconds = frame.TimeSeconds, VisibilityMeters = frame.VisibilityMeters, ThicknessMeters = frame.ThicknessMeters
    };

    private void RenderFogInputs()
    {
        _renderingFog = true;
        try
        {
            _fogElapsed.ReadOnly = _selectedFogFrame == _fogFrames[0];
            _fogElapsed.Text = FormatFogElapsed(_selectedFogFrame.TimeSeconds);
            RenderFogDistance(_fogVisibility, _selectedFogFrame.VisibilityMeters);
            RenderFogDistance(_fogThickness, _selectedFogFrame.ThicknessMeters);
            _fogError.Visible = false;
            RefreshFogClock();
        }
        finally { _renderingFog = false; }
    }

    private double DisplayFogDistance(double metres) => _fogInFeet ? Math.Round(metres / WeatherSettings.FeetToMeters) : metres;

    private void RenderFogDistance(FogDistanceEntry entry, double metres)
    {
        var value = DisplayFogDistance(metres);
        entry.Text.Text = value.ToString(CultureInfo.CurrentCulture);
        entry.Unit.Text = _fogInFeet ? "ft" : "m";
        entry.Slider.Maximum = (int)DisplayFogDistance(entry.MaximumMetres);
        entry.Slider.LargeChange = Math.Max(1, entry.Slider.Maximum / 40);
        entry.Slider.Value = (int)Math.Round(value);
    }

    private bool TryCommitFogInputs()
    {
        if (_renderingFog) return true;
        double seconds;
        double visibility;
        double thickness;
        try
        {
            var shownTime = FormatFogElapsed(_selectedFogFrame.TimeSeconds);
            seconds = _fogElapsed.ReadOnly || _fogElapsed.Text.Trim() == shownTime
                ? _selectedFogFrame.TimeSeconds : FogSeconds(_fogElapsed.Text);
            if (seconds > WeatherSettings.MaxFogTimeSeconds)
                throw new InvalidDataException(ManagerLocalization.Translate("{0} must be between {1} and {2}.",
                    ManagerLocalization.Translate("After mission start"), "00:00:00", FormatFogElapsed(WeatherSettings.MaxFogTimeSeconds)));
            if (seconds != _selectedFogFrame.TimeSeconds && _fogFrames.Any(frame => frame != _selectedFogFrame && frame.TimeSeconds == seconds))
                throw new InvalidDataException(ManagerLocalization.Translate("Another fog point already uses this time."));
            visibility = ReadFogDistance(_fogVisibility, _selectedFogFrame.VisibilityMeters);
            thickness = ReadFogDistance(_fogThickness, _selectedFogFrame.ThicknessMeters);
        }
        catch (InvalidDataException ex)
        {
            _fogError.Text = ex.Message;
            _fogError.Visible = true;
            return false;
        }
        var timeChanged = seconds != _selectedFogFrame.TimeSeconds;
        if (!timeChanged && visibility == _selectedFogFrame.VisibilityMeters && thickness == _selectedFogFrame.ThicknessMeters)
        {
            _fogError.Visible = false;
            return true;
        }
        _selectedFogFrame.TimeSeconds = seconds;
        _selectedFogFrame.VisibilityMeters = visibility;
        _selectedFogFrame.ThicknessMeters = thickness;
        RenderFogInputs();
        if (timeChanged)
        {
            _fogFrames.Sort((a, b) => a.TimeSeconds.CompareTo(b.TimeSeconds));
            RenderFogKeys();
        }
        OptionsChanged();
        return true;
    }

    private double ReadFogDistance(FogDistanceEntry entry, double originalMetres)
    {
        var max = DisplayFogDistance(entry.MaximumMetres);
        if (!double.TryParse(entry.Text.Text, out var value) || !double.IsFinite(value) || value < 0 || value > max)
        {
            var unit = _fogInFeet ? "ft" : "m";
            throw new InvalidDataException(ManagerLocalization.Translate("{0} must be between {1} and {2}.",
                entry.Caption(), $"0 {unit}", $"{max:N0} {unit}"));
        }
        // A rounded display value may represent a more precise imported value.
        if (value == DisplayFogDistance(originalMetres)) return originalMetres;
        if (value == max) return entry.MaximumMetres;
        return _fogInFeet ? Math.Min(value * WeatherSettings.FeetToMeters, entry.MaximumMetres) : value;
    }

    private static string FormatFogElapsed(double seconds)
    {
        var time = TimeSpan.FromSeconds(Math.Truncate(seconds));
        return $"{(int)time.TotalHours:D2}:{time.Minutes:D2}:{time.Seconds:D2}";
    }

    private void RefreshFogClock()
    {
        var text = "—";
        if (_selectedFogFrame is not null && _timeHours is not null && _changeTime.Checked)
        {
            var time = SelectedStartTime + TimeSpan.FromSeconds(_selectedFogFrame.TimeSeconds);
            text = time.ToString(@"hh\:mm\:ss", CultureInfo.CurrentCulture);
            if (time.Days > 0) text += $" (+{time.Days}d)";
        }
        _fogMissionClock.Text = ManagerLocalization.Translate("Mission clock {0}", text);
    }

    private void RenderFogKeys()
    {
        _fogKeys.SuspendLayout();
        try
        {
            foreach (var obsolete in _fogKeyButtons.Keys.Where(frame => !_fogFrames.Contains(frame)).ToArray())
            {
                _fogKeyButtons[obsolete].Dispose();
                _fogKeyButtons.Remove(obsolete);
            }
            for (var i = 0; i < _fogFrames.Count; i++)
            {
                var frame = _fogFrames[i];
                if (!_fogKeyButtons.TryGetValue(frame, out var button))
                {
                    button = FogButton("", () => SelectFogPoint(frame), "");
                    _fogKeyButtons.Add(frame, button);
                    _fogKeys.Controls.Add(button);
                }
                if (_fogKeys.Controls.GetChildIndex(button) != i) _fogKeys.Controls.SetChildIndex(button, i);
                button.Name = $"WeatherFogKey{i + 1}";
                button.TabIndex = i;
                button.Text = FormatFogElapsed(frame.TimeSeconds);
                var selected = ReferenceEquals(frame, _selectedFogFrame);
                button.AccessibleDescription = selected ? ManagerLocalization.Translate("Selected") : null;
                StyleFogButton(button, selected);
            }
            _fogAdd.Enabled = CanAddFogPoint;
            _fogRemove.Enabled = _selectedFogFrame != _fogFrames[0];
        }
        finally { _fogKeys.ResumeLayout(); }
    }

    private void SelectFogPoint(WeatherFogFrame target)
    {
        if (target == _selectedFogFrame || !TryCommitFogInputs()) return;
        _selectedFogFrame = target;
        RenderFogInputs();
        RenderFogKeys();
        _fogKeyButtons[target].Focus();
    }

    private bool CanAddFogPoint => _fogFrames.Count < WeatherSettings.MaxFogPoints
        && _fogFrames[^1].TimeSeconds < WeatherSettings.MaxFogTimeSeconds;

    private void AddFogPoint()
    {
        if (!TryCommitFogInputs() || !CanAddFogPoint) return;
        _selectedFogFrame = CopyFogFrame(_fogFrames[^1]);
        _selectedFogFrame.TimeSeconds = Math.Min(WeatherSettings.MaxFogTimeSeconds, _selectedFogFrame.TimeSeconds + FogPointSpacing);
        _fogFrames.Add(_selectedFogFrame);
        RenderFogInputs();
        RenderFogKeys();
        _fogElapsed.Focus();
        _fogElapsed.SelectAll();
        OptionsChanged();
    }

    private void RemoveFogPoint()
    {
        if (_selectedFogFrame == _fogFrames[0]) return;
        var index = _fogFrames.IndexOf(_selectedFogFrame);
        _fogFrames.RemoveAt(index);
        index = Math.Min(index, _fogFrames.Count - 1);
        _selectedFogFrame = _fogFrames[index];
        RenderFogInputs();
        RenderFogKeys();
        if (!_fogRemove.Enabled) _fogKeyButtons[_selectedFogFrame].Focus();
        OptionsChanged();
    }

    private void ApplyFogChrome(bool dark, Color line, Color accent, Color secondary)
    {
        _fogLine = line;
        _fogAccent = accent;
        _fogSelectedText = dark ? Color.FromArgb(146, 194, 244) : Color.FromArgb(20, 93, 158);
        _fogButtonSurface = _fogMode.BackColor;
        _fogSelectedSurface = dark ? Color.FromArgb(32, 55, 80) : Color.FromArgb(215, 233, 249);
        _fogPanel.BackColor = _fogFields.BackColor = dark ? Color.FromArgb(21, 27, 34) : Color.FromArgb(236, 242, 247);
        SetSection(_fogHeader, dark ? Color.FromArgb(29, 41, 54) : Color.FromArgb(210, 225, 236));
        SetSection(_fogEditor, dark ? Color.FromArgb(24, 34, 45) : Color.FromArgb(242, 247, 250));
        SetSection(_fogSchedule, _fogPanel.BackColor);
        _fogMissionClock.ForeColor = _fogVisibility.Unit.ForeColor = _fogThickness.Unit.ForeColor = secondary;
        _fogError.ForeColor = dark ? Color.FromArgb(255, 168, 176) : Color.FromArgb(154, 42, 53);
        StyleFogButton(_fogAdd, true);
        StyleFogButton(_fogRemove, false);
        foreach (var (frame, button) in _fogKeyButtons)
            StyleFogButton(button, frame == _selectedFogFrame);
        _fogPanel.Invalidate(true);

        static void SetSection(Control section, Color background)
        {
            section.BackColor = background;
            foreach (var child in Descendants(section))
                if (child is TableLayoutPanel or FlowLayoutPanel or TrackBar or Label) child.BackColor = background;
        }
    }

    private void StyleFogButton(Button button, bool selected)
    {
        if (_fogLine.IsEmpty) return;
        button.BackColor = selected ? _fogSelectedSurface : _fogButtonSurface;
        button.ForeColor = selected ? _fogSelectedText : ForeColor;
        button.FlatAppearance.BorderColor = selected ? _fogAccent : _fogLine;
        button.FlatAppearance.MouseOverBackColor = _fogSelectedSurface;
        button.FlatAppearance.MouseDownBackColor = _fogSelectedSurface;
        button.Invalidate();
    }
}
