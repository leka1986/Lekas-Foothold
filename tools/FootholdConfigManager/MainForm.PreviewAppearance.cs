using System.Drawing.Drawing2D;
using System.Windows.Forms;

namespace FootholdConfigManager;

internal sealed partial class MainForm
{

    private static Color PrimaryActionColor => IsDarkPalette() ? Color.FromArgb(0, 102, 235) : BrandColor;
    internal static Color InteractionHoverColor => SystemInformation.HighContrast ? SystemColors.Highlight : PreviewButton.EquipmentBlue;
    internal const int InteractionHoverWidth = 2;
    private Button? _previewCommentsButton;

    private void LayoutPreviewFooter()
    {
        if (_statusPanel is not TableLayoutPanel footer || _rootLayout is null ||
            _configSearchSurface is null || _previewCommentsButton is null) return;
        var missionSettings = _weatherWindow is { Visible: true };
        var wrapped = _previewCommentsButton.Visible && !missionSettings && ClientSize.Width < Zoomed(1070);
        footer.SuspendLayout();
        var toolbarButton = _fileMenuButton!;
        var font = toolbarButton.Font;
        var buttonHeight = toolbarButton.Height;
        var buttonMargin = new Padding(Zoomed(2));
        var rowHeight = buttonHeight + buttonMargin.Vertical;
        SetColumnWidth(footer, 0, Zoomed(190));
        SizeFooterControl(_dcsDesanitizeButton!, 2, 180);
        SizeFooterControl(_themeModeButton!, 3, 72, withIcon: true);
        SizeFooterControl(_zoomLabel, 4, 98);
        SizeFooterControl(_languageButton!, 5, 105);
        SizeFooterControl(footer.GetControlFromPosition(6, 0)!.Controls[0], 6, 60);
        SetRowHeight(footer, 0, rowHeight);
        SetRowHeight(footer, 1, wrapped ? Zoomed(40) : 0);
        SetRowHeight(_rootLayout, 2, rowHeight + (wrapped ? Zoomed(40) : 0));

        void SizeFooterControl(Control control, int column, int minimumWidth, bool withIcon = false)
        {
            control.Font = font;
            control.Margin = buttonMargin;
            // Preview buttons reserve 18 pixels for an icon and 7 for the gap.
            var padding = withIcon ? Math.Max(39, Zoomed(26)) : Math.Max(14, Zoomed(26));
            var textWidth = TextRenderer.MeasureText(control.Text, font, Size.Empty,
                TextFormatFlags.SingleLine | TextFormatFlags.NoPadding | TextFormatFlags.NoPrefix).Width;
            SetColumnWidth(footer, column, Math.Max(Zoomed(minimumWidth), textWidth + padding) + buttonMargin.Horizontal);
        }
        footer.SetCellPosition(_previewCommentsButton, new TableLayoutPanelCellPosition(wrapped ? 0 : 7, wrapped ? 1 : 0));
        footer.ResumeLayout();
        ApplyConfigSearchBarSizing();
        LayoutUpdatesPanel();
    }

    private string GetPreviewComments()
    {
        var items = GetDesignerItems(GetSelectedCategoryName(), includeTableRows: false);
        return string.Join(Environment.NewLine + Environment.NewLine, items.Select(item =>
        {
            var description = GetConfigSearchItemDescription(item);
            var rowComments = item.Entries.Select(entry => (Entry: entry, Help: GetConfigSearchEntryDescription(entry)))
                .Where(row => !string.IsNullOrWhiteSpace(row.Help))
                .Select(row => row.Entry.DisplayName + ": " + row.Help);
            return item.Label + Environment.NewLine + description + Environment.NewLine +
                string.Join(Environment.NewLine + Environment.NewLine, rowComments);
        }));
    }

    private void ShowPreviewComments()
    {
        using var dialog = new ManagerDialog(_uiZoomPercent) { Text = ManagerLocalization.Translate("Comments · {0}", GetLocalizedCategoryDisplayName(GetSelectedCategoryName())), Font = Font,
            StartPosition = FormStartPosition.CenterParent, ClientSize = new Size(Zoomed(680), Zoomed(480)),
            MinimizeBox = false, MaximizeBox = false, Padding = new Padding(Zoomed(16)) };
        var content = new TextBox { Multiline = true, ReadOnly = true, WordWrap = true,
            ScrollBars = ScrollBars.Vertical, Dock = DockStyle.Fill, Text = GetPreviewComments(), BorderStyle = BorderStyle.None };
        var close = MakeButton(ManagerLocalization.Translate("Close"), () => dialog.Close());
        close.Dock = DockStyle.Bottom;
        SizeDialogButton(close);
        dialog.Controls.Add(content);
        dialog.Controls.Add(close);
        dialog.CancelButton = close;
        ApplyDialogChrome(dialog);
        dialog.ShowDialog(this);
    }

    internal static void SizeNavigationButton(Button button, Font font, float scale)
    {
        int S(int value) => Math.Max(1, (int)Math.Ceiling(value * scale));
        StyleButton(button);
        button.MinimumSize = Size.Empty;
        button.Padding = new Padding(S(14), S(7), S(14), S(7));
        button.Font = font;
        var caption = button.Name == "MissionDownloadRefreshRelease" ? ManagerLocalization.Translate("Refresh release") : button.Text;
        button.Size = new Size(TextRenderer.MeasureText(caption, font).Width + Math.Max(14, font.Height) + button.Padding.Horizontal + button.Padding.Top,
            Math.Max(S(40), font.Height + S(16)));
        button.FlatAppearance.BorderSize = 1;
        button.TextAlign = ContentAlignment.MiddleCenter;
    }

    // Keep Button's keyboard, accessibility and click contracts; only paint the preview surface.
    internal sealed class PreviewButton : Button
    {
        internal Action<Graphics, Color>? PaintIcon { get; set; }

        public PreviewButton()
        {
            Padding = new Padding(28, 0, 8, 0);
            SetStyle(ControlStyles.UserPaint | ControlStyles.AllPaintingInWmPaint |
                ControlStyles.OptimizedDoubleBuffer | ControlStyles.ResizeRedraw, true);
        }
        internal bool KeyboardFocusOnly { get; set; } = true;
        internal bool AccentOutline { get; set; }
        internal bool TextAccentOnly { get; set; }
        internal bool RedSelectionAccent { get; set; }
        internal bool EquipmentNavigation { get; set; }
        internal bool EquipmentTopTab { get; set; }
        internal bool AiFlightPalette { get; set; }

        internal static Color EquipmentBlue => IsDarkPalette() ? Color.FromArgb(0x8B, 0xC1, 0xFF) : Color.FromArgb(0x13, 0x5B, 0xB1);
        internal static Color EquipmentBlueFill => IsDarkPalette() ? Color.FromArgb(0x20, 0x39, 0x59) : Color.FromArgb(0xDB, 0xEA, 0xFD);
        private bool _selectionEmphasis;
        internal bool SelectionEmphasis
        {
            get => _selectionEmphasis;
            set
            {
                if (_selectionEmphasis == value) return;
                _selectionEmphasis = value;
                if (EquipmentTopTab || AiFlightPalette && EquipmentNavigation) UpdateOptionsTabDescription();
                Invalidate();
            }
        }
        private bool _optionsChangedIndicator;
        internal bool OptionsChangedIndicator
        {
            get => _optionsChangedIndicator;
            set
            {
                if (_optionsChangedIndicator == value) return;
                _optionsChangedIndicator = value;
                UpdateOptionsTabDescription();
                Invalidate();
            }
        }
        private bool _importedNewIndicator;
        internal bool ImportedNewIndicator
        {
            get => _importedNewIndicator;
            set
            {
                if (_importedNewIndicator == value) return;
                _importedNewIndicator = value;
                UpdateOptionsTabDescription();
                Invalidate();
            }
        }

        private void UpdateOptionsTabDescription()
        {
            var description = OptionsChangedIndicator
                ? SelectionEmphasis ? ManagerLocalization.Translate("Selected. Options changed.") : ManagerLocalization.Translate("Options changed.")
                : SelectionEmphasis ? ManagerLocalization.Translate("Selected") : null;
            AccessibleDescription = ImportedNewIndicator
                ? string.Join(" ", new[] { description, ManagerLocalization.Translate("NEW") }.Where(text => !string.IsNullOrEmpty(text)))
                : description;
        }
        private bool _actionEmphasis;
        internal bool ActionEmphasis { get => _actionEmphasis; set { if (_actionEmphasis != value) { _actionEmphasis = value; Invalidate(); } } }
        private bool _hasUpdateNotice;
        internal string UpdateBadgeCaption { get; set; } = "NEW";

        internal bool HasUpdateNotice
        {
            get => _hasUpdateNotice;
            set { if (_hasUpdateNotice != value) { _hasUpdateNotice = value; Invalidate(); } }
        }
        private bool _hover;
        private bool _pressed;

        protected override void OnMouseEnter(EventArgs e) { _hover = true; Invalidate(); base.OnMouseEnter(e); }
        protected override void OnMouseLeave(EventArgs e) { _hover = _pressed = false; Invalidate(); base.OnMouseLeave(e); }
        protected override void OnMouseDown(MouseEventArgs e) { _pressed = e.Button == MouseButtons.Left; Invalidate(); base.OnMouseDown(e); }
        protected override void OnMouseUp(MouseEventArgs e) { _pressed = false; Invalidate(); base.OnMouseUp(e); }
        protected override void OnMouseCaptureChanged(EventArgs e) { if (!Capture) _pressed = false; Invalidate(); base.OnMouseCaptureChanged(e); }

        protected override void OnPaint(PaintEventArgs e)
        {
            if (Width < 2 || Height < 2) return;
            e.Graphics.Clear(Parent?.BackColor ?? MainBackground);
            e.Graphics.SmoothingMode = SmoothingMode.AntiAlias;
            var drawFocusCue = Focused && (!KeyboardFocusOnly || InputChrome.KeyboardInputActive);
            if (EquipmentTopTab)
            {
                PaintEquipmentTab(e.Graphics, drawFocusCue);
                return;
            }
            var warehouseApply = Name == "ApplyWarehouseWeaponRules";
            var primary = (Text == "Add row" || warehouseApply) && !TextAccentOnly;
            var primaryFill = warehouseApply && IsDarkPalette() ? Color.FromArgb(39, 98, 152) : PrimaryActionColor;
            var updateNotice = HasUpdateNotice && Enabled;
            var highContrast = SystemInformation.HighContrast;
            var backNavigation = Name is "MissionDownloadBack" or "MissionFilesBack" or "FilesUpdatesBack" or "DataFolderBack"
                || Text == "Back" || Text.StartsWith("Back to ", StringComparison.Ordinal);
            var pageNavigation = backNavigation || Name is "MissionDownloadRefreshRelease" or "MissionDownloadChangelog" or "FilesUpdatesManagerAction";
            var outlined = (updateNotice || AccentOutline && Enabled) && !highContrast;
            var emphasized = !outlined && (HasUpdateNotice || ActionEmphasis || AccentOutline || SelectionEmphasis) && Enabled;
            var noticeFill = highContrast ? SystemColors.Highlight : SelectionEmphasis && RedSelectionAccent
                ? IsDarkPalette() ? Color.FromArgb(73, 42, 53) : Color.FromArgb(251, 230, 231)
                : SelectionEmphasis && EquipmentNavigation ? EquipmentBlueFill
                : SelectionEmphasis
                ? IsDarkPalette() ? Color.FromArgb(32, 57, 76) : Color.FromArgb(221, 235, 249)
                : Name == "FilesUpdatesCheckMissions" ? IsDarkPalette() ? Color.FromArgb(70, 212, 203) : Color.FromArgb(7, 95, 92)
                : IsDarkPalette() ? Color.FromArgb(63, 223, 202) : Color.FromArgb(8, 122, 115);
            var noticeText = highContrast ? SystemColors.HighlightText : SelectionEmphasis && RedSelectionAccent
                ? IsDarkPalette() ? Color.FromArgb(255, 174, 175) : Color.FromArgb(150, 45, 54)
                : SelectionEmphasis && EquipmentNavigation ? EquipmentBlue
                : SelectionEmphasis
                ? IsDarkPalette() ? Color.FromArgb(155, 205, 255) : Color.FromArgb(24, 82, 137)
                : IsDarkPalette() ? Color.FromArgb(7, 46, 42) : Color.White;
            var fillColor = !Enabled ? BackColor : emphasized ? noticeFill : primary ? primaryFill
                : _pressed ? FlatAppearance.MouseDownBackColor : _hover ? FlatAppearance.MouseOverBackColor : BackColor;
            if (pageNavigation && Enabled && !highContrast && (_hover || _pressed))
                fillColor = _pressed ? IsDarkPalette() ? Color.FromArgb(32, 57, 76) : Color.FromArgb(221, 235, 249)
                    : IsDarkPalette() ? Color.FromArgb(41, 64, 86) : Color.FromArgb(221, 234, 245);
            var textColor = !Enabled ? AiFlightPalette ? ConfigSearchSurface.ColorBlend(AiFlightPanelColor, AiFlightMutedColor, .65f) : HelpTextColor
                : TextAccentOnly && Text is "Add row" or "Easy"
                ? highContrast ? SystemColors.ControlText : IsDarkPalette() ? Color.FromArgb(0x8B, 0xC4, 0xFF) : Color.FromArgb(7, 90, 169)
                : outlined ? noticeFill : emphasized ? noticeText : primary ? Color.White : ForeColor;
            if (pageNavigation && Enabled && _hover && !highContrast)
                textColor = IsDarkPalette() ? Color.FromArgb(234, 243, 255) : Color.FromArgb(16, 54, 84);
            using var shape = ConfigSearchSurface.RoundedRectangle(new RectangleF(0.5F, 0.5F, Width - 1, Height - 1), 5);
            using var fill = new SolidBrush(fillColor);
            e.Graphics.FillPath(fill, shape);
            var blueHover = Enabled && _hover;
            if (blueHover || primary || emphasized || outlined || FlatAppearance.BorderSize > 0)
            {
                var borderColor = outlined ? Color.FromArgb((noticeFill.R + BorderColor.R) / 2,
                    (noticeFill.G + BorderColor.G) / 2, (noticeFill.B + BorderColor.B) / 2)
                    : emphasized ? noticeFill : primary ? primaryFill : FlatAppearance.BorderColor;
                if (!highContrast && Name == "FilesUpdatesCheckMissions" && outlined) borderColor = IsDarkPalette() ? Color.FromArgb(56, 135, 141) : Color.FromArgb(75, 139, 136);
                else if (!highContrast && SelectionEmphasis && emphasized) borderColor = RedSelectionAccent
                    ? IsDarkPalette() ? Color.FromArgb(173, 102, 114) : Color.FromArgb(173, 87, 98)
                    : IsDarkPalette() ? Color.FromArgb(69, 99, 125) : Color.FromArgb(95, 135, 171);
                if (pageNavigation && Enabled && !highContrast) borderColor = _hover || drawFocusCue
                    ? IsDarkPalette() ? Color.FromArgb(116, 160, 199) : Color.FromArgb(83, 123, 155)
                    : IsDarkPalette() ? Color.FromArgb(69, 96, 120) : ControlBorderColor;
                if (AiFlightPalette && !highContrast) borderColor = AiFlightEdgeColor;
                if (blueHover)
                    borderColor = InteractionHoverColor;
                using var border = new Pen(borderColor, blueHover ? InteractionHoverWidth
                    : pageNavigation && drawFocusCue && Enabled && !highContrast ? 2
                    : primary || emphasized || outlined ? 1 : FlatAppearance.BorderSize);
                e.Graphics.DrawPath(border, shape);
            }
            if (PaintIcon is not null)
            {
                PaintIcon(e.Graphics, textColor);
                if (drawFocusCue) ControlPaint.DrawFocusRectangle(e.Graphics, Rectangle.Inflate(ClientRectangle, -4, -4), textColor, fillColor);
                return;
            }
            if (updateNotice)
            {
                var badgeSize = TextRenderer.MeasureText(UpdateBadgeCaption, Font, Size.Empty, TextFormatFlags.SingleLine | TextFormatFlags.NoPadding);
                var badge = new Rectangle(Width - badgeSize.Width - 21, (Height - Font.Height - 6) / 2, badgeSize.Width + 12, Font.Height + 6);
                using var badgeFill = new SolidBrush(noticeFill);
                e.Graphics.FillRectangle(badgeFill, badge);
                if (highContrast) e.Graphics.DrawRectangle(SystemPens.HighlightText, badge);
                TextRenderer.DrawText(e.Graphics, UpdateBadgeCaption, Font, badge, noticeText,
                    TextFormatFlags.SingleLine | TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPadding);
                var updateIconSize = Math.Min(18, Math.Max(12, Height - 14));
                DrawToolbarIcon(e.Graphics, ToolbarIconKind.Import, new Rectangle(9, (Height - updateIconSize) / 2, updateIconSize, updateIconSize), textColor);
                var textLeft = 9 + updateIconSize + 7;
                TextRenderer.DrawText(e.Graphics, Text, Font, new Rectangle(textLeft, 0, Math.Max(1, badge.Left - textLeft - 7), Height), textColor,
                    TextFormatFlags.SingleLine | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPadding | TextFormatFlags.EndEllipsis);
                if (drawFocusCue) ControlPaint.DrawFocusRectangle(e.Graphics, Rectangle.Inflate(ClientRectangle, -4, -4), textColor, fillColor);
                return;
            }
            if (Text is "?" or "▾" or "▸")
            {
                TextRenderer.DrawText(e.Graphics, Text, Font, ClientRectangle, textColor,
                    TextFormatFlags.SingleLine | TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter |
                    TextFormatFlags.NoPadding);
                if (drawFocusCue) ControlPaint.DrawFocusRectangle(e.Graphics, Rectangle.Inflate(ClientRectangle, -3, -3), textColor, fillColor);
                return;
            }
            if (Text is "Dark mode" or "Light mode")
            {
                DrawCategoryIcon(e.Graphics, Text == "Dark mode" ? "Moon" : "Sun",
                    new Rectangle((Width - 18) / 2, (Height - 18) / 2, 18, 18), textColor);
                if (drawFocusCue) ControlPaint.DrawFocusRectangle(e.Graphics, Rectangle.Inflate(ClientRectangle, -5, -5), textColor, fillColor);
                return;
            }
            var scanToolbar = Name is "FilesUpdatesCheckMissions" or "FilesUpdatesAutoScan" or "FilesUpdatesSourcesToggle";
            var iconName = backNavigation ? "Back" : Name switch
            {
                "FilesUpdatesCheckMissions" => "Scan", "FilesUpdatesAutoScan" => SelectionEmphasis ? "Check" : "Auto scan", "FilesUpdatesSourcesToggle" => "Scan options",
                "MissionDownloadChangelog" => "Document",
                "FilesUpdatesManualDownload" => "Download",
                "MissionDownloadRefreshRelease" => "Reload",
                "MissionFilesDelete" or "WeatherFogRemove" => "Remove",
                "WeatherExportUseOriginalName" => "Undo",
                "ManagerTheme" => IsDarkPalette() ? "Moon" : "Sun",
                _ => Text switch
            {
                "Add row" => "Add", "Remove selected" => "Remove", "Presets..." => "Presets",
                "Refresh release" or "Refreshing…" => "Reload",
                "Instance ▼" => "Mission options", "Copy To..." => "Copy", "Comments" => "Message Of The Day",
                _ => ""
                }
            };
            var iconSize = scanToolbar || pageNavigation ? Math.Max(14, Font.Height) : Math.Min(18, Math.Max(12, Height - 14));
            var textFlags = TextFormatFlags.SingleLine | TextFormatFlags.NoPadding;
            if (!UseMnemonic) textFlags |= TextFormatFlags.NoPrefix;
            var textSize = TextRenderer.MeasureText(Text, Font, Size.Empty, textFlags);
            var gap = iconName.Length == 0 ? 0 : iconSize + (scanToolbar || pageNavigation ? Padding.Top : 7);
            var right = Width - (ImportedNewIndicator ? PaintNavigationIndicators(e.Graphics, textColor) : 0);
            var left = Math.Max(7, (right - textSize.Width - gap) / 2);
            if (iconName is "Reload" or "Undo") DrawToolbarIcon(e.Graphics, iconName == "Undo" ? ToolbarIconKind.Undo : ToolbarIconKind.Reload,
                new Rectangle(left, (Height - iconSize) / 2, iconSize, iconSize), textColor);
            else if (gap > 0) DrawCategoryIcon(e.Graphics, iconName,
                new Rectangle(left, (Height - iconSize) / 2, iconSize, iconSize), textColor);
            TextRenderer.DrawText(e.Graphics, Text, Font, new Rectangle(left + gap, 0, Math.Max(0, right - left - gap - 7), Height),
                textColor, textFlags | TextFormatFlags.VerticalCenter | TextFormatFlags.EndEllipsis);
            if (drawFocusCue) ControlPaint.DrawFocusRectangle(e.Graphics, Rectangle.Inflate(ClientRectangle, -5, -5), textColor, fillColor);
        }
        private void PaintEquipmentTab(Graphics graphics, bool focus)
        {
            var highContrast = SystemInformation.HighContrast;
            var selected = Enabled && SelectionEmphasis;
            var accent = highContrast ? SystemColors.Highlight : EquipmentBlue;
            var text = highContrast ? Enabled ? selected ? SystemColors.HighlightText : SystemColors.ControlText : SystemColors.GrayText
                : selected ? accent : IsDarkPalette()
                    ? (Enabled ? Color.FromArgb(0xA5, 0xB8, 0xCE) : Color.FromArgb(0x65, 0x76, 0x88))
                    : (Enabled ? Color.FromArgb(0x46, 0x5D, 0x76) : SystemColors.GrayText);
            if (selected || _hover && Enabled)
            {
                var fill = selected ? highContrast ? SystemColors.Highlight : EquipmentBlueFill : HeaderBackground;
                var radius = Math.Max(4, Height / 7);
                using var path = ConfigSearchSurface.RoundedRectangle(new RectangleF(0.5F, 0.5F, Width - 1, Height + radius), radius);
                using var brush = new SolidBrush(fill);
                graphics.FillPath(brush, path);
                if (_hover && Enabled)
                {
                    using var outline = new Pen(InteractionHoverColor, InteractionHoverWidth);
                    graphics.DrawPath(outline, path);
                }
            }
            if (selected)
            {
                using var line = new SolidBrush(accent);
                var height = Math.Max(2, Height / 17);
                graphics.FillRectangle(line, 0, Height - height, Width, height);
            }
            var labelBounds = ClientRectangle;
            labelBounds.Width = Math.Max(0, labelBounds.Width - PaintNavigationIndicators(graphics, text));
            TextRenderer.DrawText(graphics, Text, Font, labelBounds, text,
                TextFormatFlags.SingleLine | TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter |
                TextFormatFlags.NoPadding | TextFormatFlags.EndEllipsis);
            if (focus) ControlPaint.DrawFocusRectangle(graphics, Rectangle.Inflate(ClientRectangle, -3, -4));
        }

        private int PaintNavigationIndicators(Graphics graphics, Color text)
        {
            if (!OptionsChangedIndicator && !ImportedNewIndicator) return 0;
            var size = Math.Max(5, Height / 6);
            var inset = Math.Max(4, Height / 9);
            var x = Width - size - inset;
            var y = (Height - size) / 2;
            var highContrast = SystemInformation.HighContrast;
            if (OptionsChangedIndicator)
            {
                using var changed = new SolidBrush(highContrast ? text : EquipmentBlue);
                graphics.FillEllipse(changed, x, y, size, size);
                x -= size + inset;
            }
            if (ImportedNewIndicator)
            {
                using var added = new SolidBrush(highContrast ? text : GetNewBadgeBorderColor());
                graphics.FillEllipse(added, x, y, size, size);
            }
            return (OptionsChangedIndicator ? size : 0) + (ImportedNewIndicator ? size + inset : 0);
        }
    }

    private void UpdateTemplateHeading(Control editor, DesignerItem item)
    {
        var header = editor.Tag is TableEditorBinding binding ? binding.Header
            : editor.Controls.OfType<FlowLayoutPanel>().FirstOrDefault();
        var label = header?.Controls.OfType<Label>().FirstOrDefault();
        if (label is null) return;
        label.Text = item.Label;
    }

    private void ApplyTemplateAppearance(Control editor, DesignerItem item)
    {
        UpdateTemplateHeading(editor, item);
        static void ApplyGridAppearance(DataGridView grid)
        {
            if (grid.Columns.Count == 2 && grid.Columns[1] is DataGridViewCheckBoxColumn)
            {
                grid.Columns[0].HeaderText = ManagerLocalization.Translate("Template name");
                grid.Columns[1].DefaultCellStyle.Alignment = DataGridViewContentAlignment.MiddleCenter;
            }
        }
        if (editor.Tag is TableEditorBinding binding)
        {
            ApplyGridAppearance(binding.Grid);
            return;
        }

        foreach (var grid in EnumerateChildControls<DataGridView>(editor))
        {
            ApplyGridAppearance(grid);
        }
    }

    private static void DrawCategoryIcon(Graphics graphics, string name, Rectangle bounds, Color color)
    {
        var saved = graphics.Save();
        graphics.TranslateTransform(bounds.X, bounds.Y);
        graphics.ScaleTransform(bounds.Width / 20F, bounds.Height / 20F);
        graphics.SmoothingMode = SmoothingMode.AntiAlias;
        using var pen = new Pen(color, 1.35F) { StartCap = LineCap.Round, EndCap = LineCap.Round, LineJoin = LineJoin.Round };
        void Lines(params PointF[] points) => graphics.DrawLines(pen, points);
        switch (name)
        {
            case "Back":
                graphics.DrawLine(pen, 3, 10, 17, 10); Lines(new(9, 4), new(3, 10), new(9, 16)); break;
            case "Book":
                Lines(new(10, 5), new(6, 3), new(2, 3), new(2, 15), new(6, 15), new(10, 17),
                    new(14, 15), new(18, 15), new(18, 3), new(14, 3), new(10, 5));
                graphics.DrawLine(pen, 10, 5, 10, 17); break;
            case "Download":
                graphics.DrawLine(pen, 10, 2, 10, 13);
                Lines(new(6, 9), new(10, 13), new(14, 9));
                Lines(new(3, 13), new(3, 17), new(17, 17), new(17, 13)); break;
            case "Check":
                Lines(new(4, 10), new(8, 14), new(16, 6)); break;
            case "Scan":
                graphics.DrawLine(pen, 3, 7, 3, 3); graphics.DrawLine(pen, 3, 3, 7, 3);
                graphics.DrawLine(pen, 13, 3, 17, 3); graphics.DrawLine(pen, 17, 3, 17, 7);
                graphics.DrawLine(pen, 17, 13, 17, 17); graphics.DrawLine(pen, 17, 17, 13, 17);
                graphics.DrawLine(pen, 7, 17, 3, 17); graphics.DrawLine(pen, 3, 17, 3, 13);
                graphics.DrawLine(pen, 7, 10, 13, 10); break;
            case "Auto scan":
                graphics.DrawArc(pen, 3, 3, 14, 14, 180, 165); graphics.DrawArc(pen, 3, 3, 14, 14, 0, 165);
                Lines(new(17, 3), new(17, 8), new(12, 8)); Lines(new(3, 17), new(3, 12), new(8, 12)); break;
            case "Scan options":
                for (var i = 0; i < 3; i++) { var y = 4 + i * 6; var x = i == 1 ? 6 : 13;
                    graphics.DrawLine(pen, 2, y, 18, y); graphics.DrawLine(pen, x, y - 2, x, y + 2); } break;
            case "Moon":
                graphics.DrawArc(pen, 3, 3, 14, 14, 35, 280);
                graphics.DrawArc(pen, 7, 0, 13, 13, 83, 204); break;
            case "Sun":
                graphics.DrawEllipse(pen, 6, 6, 8, 8);
                for (var i = 0; i < 8; i++) { var a = i * Math.PI / 4; graphics.DrawLine(pen,
                    10 + (float)Math.Cos(a) * 7, 10 + (float)Math.Sin(a) * 7, 10 + (float)Math.Cos(a) * 9, 10 + (float)Math.Sin(a) * 9); } break;
            case "Add":
            case "CSAR":
                graphics.DrawLine(pen, 10, 3, 10, 17); graphics.DrawLine(pen, 3, 10, 17, 10); break;
            case "Remove":
                graphics.DrawRectangle(pen, 6, 6, 9, 11); graphics.DrawLine(pen, 4, 4, 17, 4);
                graphics.DrawLine(pen, 8, 2, 13, 2); graphics.DrawLine(pen, 9, 8, 9, 14); graphics.DrawLine(pen, 12, 8, 12, 14); break;
            case "Presets":
                foreach (var x in new[] { 3, 12 }) foreach (var y in new[] { 3, 12 }) graphics.DrawRectangle(pen, x, y, 5, 5); break;
            case "Copy":
                graphics.DrawRectangle(pen, 3, 3, 10, 12); graphics.DrawRectangle(pen, 7, 7, 10, 12); break;
            case "Mission options":
                graphics.DrawEllipse(pen, 5, 5, 10, 10); graphics.DrawEllipse(pen, 8, 8, 4, 4);
                for (var i = 0; i < 8; i++) { var a = i * Math.PI / 4; graphics.DrawLine(pen,
                    10 + (float)Math.Cos(a) * 6, 10 + (float)Math.Sin(a) * 6, 10 + (float)Math.Cos(a) * 9, 10 + (float)Math.Sin(a) * 9); } break;
            case "Difficulty":
                graphics.DrawRectangle(pen, 3, 12, 3, 5); graphics.DrawRectangle(pen, 8, 8, 3, 9); graphics.DrawRectangle(pen, 13, 3, 3, 14); break;
            case "Difficulty advanced":
                for (var i = 0; i < 3; i++) { var y = 4 + i * 6; graphics.DrawLine(pen, 2, y, 18, y); graphics.DrawEllipse(pen, i == 1 ? 5 : 12, y - 2, 4, 4); } break;
            case "Message Of The Day":
                Lines(new(3, 3), new(17, 3), new(17, 14), new(8, 14), new(3, 18), new(3, 3)); break;
            case "Welcome Message Callsigns":
                graphics.DrawEllipse(pen, 7, 2, 6, 6); graphics.DrawArc(pen, 3, 10, 14, 14, 180, 180); graphics.DrawLine(pen, 3, 17, 17, 17); break;
            case "AI Flights":
                Lines(new(6, 2), new(10, 11), new(6, 9), new(2, 11), new(6, 2));
                Lines(new(14, 8), new(18, 17), new(14, 15), new(10, 17), new(14, 8)); break;
            case "Ground Units":
            case "Ground Units / Air Defenses":
                Lines(new(3, 11), new(17, 11), new(19, 14), new(17, 17), new(3, 17), new(1, 14), new(3, 11));
                Lines(new(5, 11), new(7, 7), new(12, 7), new(14, 11));
                graphics.DrawLine(pen, 12, 8, 18, 5);
                graphics.DrawEllipse(pen, 5, 13, 2, 2); graphics.DrawEllipse(pen, 9, 13, 2, 2);
                graphics.DrawEllipse(pen, 13, 13, 2, 2); break;
            case "Escort":
            case "Aircraft / Weapons":
                Lines(new(10, 2), new(12, 8), new(18, 12), new(18, 14), new(12, 12), new(12, 16), new(14, 18), new(10, 17),
                    new(6, 18), new(8, 16), new(8, 12), new(2, 14), new(2, 12), new(8, 8), new(10, 2)); break;
            case "Logistics / Warehouse":
                Lines(new(3, 6), new(10, 2), new(17, 6), new(17, 14), new(10, 18), new(3, 14), new(3, 6), new(10, 10), new(17, 6));
                graphics.DrawLine(pen, 10, 10, 10, 18); break;
            case "Shop / Rewards":
                Lines(new(2, 3), new(4, 3), new(6, 13), new(16, 13), new(18, 6), new(5, 6));
                graphics.DrawEllipse(pen, 6, 16, 2, 2); graphics.DrawEllipse(pen, 14, 16, 2, 2); break;
            case "CTLD":
                graphics.DrawRectangle(pen, 2, 5, 10, 10); graphics.DrawRectangle(pen, 12, 9, 6, 6);
                graphics.DrawEllipse(pen, 4, 14, 4, 4); graphics.DrawEllipse(pen, 13, 14, 4, 4); break;
            case "Flight Time":
                graphics.DrawEllipse(pen, 2, 2, 16, 16); Lines(new(10, 5), new(10, 10), new(14, 12)); break;
            case "Tankers":
                graphics.DrawRectangle(pen, 4, 3, 9, 15); graphics.DrawRectangle(pen, 6, 5, 5, 4);
                Lines(new(13, 5), new(17, 8), new(17, 15), new(15, 15), new(15, 10)); break;
            case "EWRS":
                graphics.DrawLine(pen, 10, 8, 10, 18); graphics.DrawEllipse(pen, 8, 5, 4, 4);
                graphics.DrawArc(pen, 4, 2, 12, 12, 130, 100); graphics.DrawArc(pen, 4, 2, 12, 12, -50, 100);
                graphics.DrawArc(pen, 1, -1, 18, 18, 135, 90); graphics.DrawArc(pen, 1, -1, 18, 18, -45, 90); break;
            case "AIEN":
                graphics.DrawRectangle(pen, 5, 5, 10, 10);
                for (var i = 0; i < 3; i++) { var d = 7 + i * 3; graphics.DrawLine(pen, d, 2, d, 5); graphics.DrawLine(pen, d, 15, d, 18);
                    graphics.DrawLine(pen, 2, d, 5, d); graphics.DrawLine(pen, 15, d, 18, d); } break;
            case "F10 Map":
                Lines(new(2, 4), new(7, 2), new(13, 5), new(18, 3), new(18, 16), new(13, 18), new(7, 15), new(2, 17), new(2, 4));
                graphics.DrawLine(pen, 7, 2, 7, 15); graphics.DrawLine(pen, 13, 5, 13, 18); break;
            case "Frequencies":
                graphics.DrawRectangle(pen, 2, 7, 16, 10); graphics.DrawLine(pen, 4, 7, 14, 2);
                graphics.DrawEllipse(pen, 5, 10, 4, 4); graphics.DrawLine(pen, 12, 10, 15, 10);
                graphics.DrawLine(pen, 12, 13, 15, 13); break;
            case "Carriers":
                graphics.DrawLine(pen, 2, 10, 18, 10); graphics.DrawLine(pen, 3, 10, 5, 16);
                graphics.DrawLine(pen, 5, 16, 15, 16); graphics.DrawLine(pen, 15, 16, 18, 10);
                graphics.DrawRectangle(pen, 11, 6, 4, 4); graphics.DrawLine(pen, 13, 3, 13, 6);
                graphics.DrawLine(pen, 3, 13, 17, 13); break;
            case "Admin Commands":
                graphics.DrawRectangle(pen, 2, 3, 16, 14);
                graphics.DrawLine(pen, 5, 7, 8, 10); graphics.DrawLine(pen, 8, 10, 5, 13);
                graphics.DrawLine(pen, 11, 13, 15, 13); break;
            default:
                graphics.DrawRectangle(pen, 5, 2, 11, 16); graphics.DrawLine(pen, 8, 6, 13, 6);
                graphics.DrawLine(pen, 8, 10, 13, 10); graphics.DrawLine(pen, 8, 14, 13, 14); break;
        }
        graphics.Restore(saved);
    }
}
