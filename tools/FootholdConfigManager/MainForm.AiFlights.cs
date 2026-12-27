using System.Drawing;
using System.Drawing.Drawing2D;
using System.Windows.Forms;

namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    private const string AiFlightsCategory = "AI Flights";
    private const string AiFlightRolesName = "AiFlightRoles";
    private const int AiFlightDefaultRows = 14;
    private static readonly (string Label, string Red, string? Blue)[] AiFlightRoles =
    [
        ("CAP", "RedCapPlaneEnabled", "BlueCapPlaneEnabled"),
        ("CAS planes", "RedCasPlaneEnabled", "BlueCasPlaneEnabled"),
        ("SEAD", "RedSeadPlaneEnabled", "BlueSeadPlaneEnabled"),
        ("Runway strike", "RedRunwayStrikePlaneEnabled", null),
        ("Enemy strike", "RedEnemyStrikePlaneEnabled", null),
        ("CAS helicopters", "RedCasHeloEnabled", "BlueCasHeloEnabled"),
        ("Supply helicopters", "RedSupplyHeloEnabled", "BlueSupplyHeloEnabled")
    ];

    private static bool IsAiFlightTemplate(string key) => AiFlightRoles.Any(role => role.Red == key || role.Blue == key);

    private static void ApplyNewTemplateEraDefaults(ConfigDocument document, IReadOnlyList<ConfigEntry> newEntries)
    {
        var newTemplateKeys = newEntries.Where(entry => IsAiFlightTemplate(entry.ParentKey) || entry.ParentKey == BlueSamTableKey)
            .Select(entry => entry.DisplayKey).ToHashSet(StringComparer.Ordinal);
        if (newTemplateKeys.Count == 0) return;

        var eraEntry = document.Entries.LastOrDefault(entry => entry.ParentKey.Length == 0 && IsEraSourceEntry(entry));
        if (eraEntry is null) return;
        var era = NormalizeAircraftEra(eraEntry.ValueText);
        if (era is not ("Modern" or "Coldwar" or "Vietnam")) return;

        foreach (var entry in document.Entries)
        {
            if (entry.Kind == ConfigValueKind.Boolean && newTemplateKeys.Contains(entry.DisplayKey) &&
                TryReadRowEras(entry, out var eras))
                entry.ValueText = eras.Contains(era) ? "true" : "false";
        }
    }

    private readonly Dictionary<string, string> _aiFlightSearchTexts = new(StringComparer.Ordinal);
    private string? _aiFlightRole;
    private bool _aiFlightBlue;

    private static Color AiFlightPageColor => IsDarkPalette() ? Color.FromArgb(0x10, 0x18, 0x21) : Color.FromArgb(0xED, 0xF2, 0xF8);
    private static Color AiFlightPanelColor => IsDarkPalette() ? Color.FromArgb(0x17, 0x23, 0x30) : Color.FromArgb(0xF8, 0xFA, 0xFD);
    private static Color AiFlightButtonColor => IsDarkPalette() ? Color.FromArgb(0x1C, 0x2B, 0x3C) : Color.FromArgb(0xE9, 0xEF, 0xF7);
    private static Color AiFlightEdgeColor => IsDarkPalette() ? Color.FromArgb(0x34, 0x46, 0x5A) : Color.FromArgb(0xC5, 0xD3, 0xE3);
    private static Color AiFlightTextColor => IsDarkPalette() ? Color.FromArgb(0xEE, 0xF5, 0xFD) : Color.FromArgb(0x14, 0x24, 0x3A);
    private static Color AiFlightMutedColor => IsDarkPalette() ? Color.FromArgb(0xA5, 0xB8, 0xCE) : Color.FromArgb(0x47, 0x61, 0x7C);
    private static Color AiFlightLockFill => IsDarkPalette() ? Color.FromArgb(0x3B, 0x30, 0x20) : Color.FromArgb(0xF5, 0xEB, 0xD6);
    private static Color AiFlightLockText => IsDarkPalette() ? Color.FromArgb(0xF7, 0xCB, 0x7A) : Color.FromArgb(0x79, 0x54, 0x17);

    private AiFlightRoleView? ArrangeAiFlightRoles(TableLayoutPanel panel, Dictionary<string, OptionsMarkerTarget> targets)
    {
        var view = panel.Controls[AiFlightRolesName] as AiFlightRoleView;
        if (!targets.Values.Any(target => target.Editor is AiFlightEditor))
        {
            if (view is not null) ControlTreeDisposer.Dispose(view, _toolTip);
            return null;
        }
        if (view is null)
        {
            view = new AiFlightRoleView(this) { Name = AiFlightRolesName, MinimumSize = new Size(Zoomed(400), 0) };
            panel.Controls.Add(view, 0, 1);
        }
        view.Bind(targets);
        return view;
    }

    private void RevealAiFlightRole(Control target)
    {
        if (target is AiFlightEditor editor) editor.OpenCoalition(editor.Blue);
    }

    private AiFlightRoleView? CachedAiFlightRoles() =>
        _categoryPanelCache.GetValueOrDefault(AiFlightsCategory)?.Controls[AiFlightRolesName] as AiFlightRoleView;

    private void RefreshAiFlightRows(IReadOnlyList<ConfigEntry> entries)
    {
        var view = CachedAiFlightRoles();
        if (view is null) return;
        foreach (var entry in entries)
            view.Editors.GetValueOrDefault(entry.ParentKey)?.RefreshEntry(entry, verifyVisibility: true);
    }

    private void RefreshAiFlightLocks(IReadOnlySet<string> keys)
    {
        var view = CachedAiFlightRoles();
        if (view is null) return;
        foreach (var editor in view.Editors.Values)
            editor.RefreshLocks(keys);
    }

    private void ChangeAiFlightValue(ConfigEntry entry, bool enabled)
    {
        using var transition = BeginOptionsTransition(entry.DisplayName);
        var oldValue = entry.ValueText;
        var newValue = enabled ? "true" : "false";
        entry.ValueText = newValue;
        var beforeUndoCount = _undoStack.Count;
        SetEntryValueUndoAction(entry, oldValue, newValue, () => RefreshAiFlightEntry(entry, verifyVisibility: true));
        var sourceUndo = _undoStack.Count >= beforeUndoCount && _undoStack.TryPeek(out var addedStep) ? addedStep : null;
        var afterSourceCount = _undoStack.Count;
        var aircraft = ActivateRequiredAircraft(entry);
        ApplyTupleChoiceDefaults(entry);
        GroupAutomaticAircraftUndo(aircraft, entry, oldValue, sourceUndo, afterSourceCount);
        RefreshAiFlightEntry(entry);
        RefreshDependentEditors(entry, aircraft);
        SetChangedStatus();
        RefreshVisibleWhenTargets(entry);
    }

    private void RefreshAiFlightEntry(ConfigEntry entry, bool verifyVisibility = false) =>
        CachedAiFlightRoles()?.Editors.GetValueOrDefault(entry.ParentKey)?.RefreshEntry(entry, verifyVisibility);

    private static void PaintAiFlightCell(SmoothDataGridView grid, DataGridViewCellPaintingEventArgs args,
        Font font, bool enabled, bool canToggle, bool hovered, bool selected, int checkboxSize, int checkboxStroke,
        string? pending, Font badgeFont, Size badgeSize, int badgeRadius, int badgeGap, string? caption = null)
    {
        var graphics = args.Graphics!;
        var bounds = args.CellBounds;
        var scale = grid.DeviceDpi / 96f;
        var contrast = SystemInformation.HighContrast;
        var background = contrast ? selected ? SystemColors.Highlight : SystemColors.Window :
            selected ? SelectionBackground : hovered ? EditorBackground : MainBackground;
        using var fill = new SolidBrush(background);
        graphics.FillRectangle(fill, bounds);
        using var edge = new Pen(contrast ? SystemColors.WindowText : BorderColor);
        graphics.DrawLine(edge, bounds.Left, bounds.Bottom - 1, bounds.Right, bounds.Bottom - 1);
        if (args.ColumnIndex == 0)
        {
            graphics.DrawLine(edge, bounds.Left, bounds.Top, bounds.Left, bounds.Bottom - 1);
            if (canToggle && !contrast)
            {
                using var checkboxBorder = new Pen(BorderColor);
                PaintEquipmentCheckbox(graphics, bounds, checkboxSize, checkboxStroke, enabled, checkboxBorder);
            }
            else
            {
                var state = enabled ? ButtonState.Checked : ButtonState.Normal;
                if (!canToggle) state |= ButtonState.Inactive;
                ControlPaint.DrawCheckBox(graphics, new Rectangle(bounds.X + (bounds.Width - checkboxSize) / 2,
                    bounds.Y + (bounds.Height - checkboxSize) / 2, checkboxSize, checkboxSize), state);
            }
        }
        else if (bounds.Width > 18)
        {
            var text = Rectangle.Inflate(bounds, -(int)Math.Ceiling(5 * scale), -1);
            if (pending is not null && text.Width >= badgeSize.Width + badgeGap + badgeSize.Height)
            {
                var height = Math.Min(text.Height, badgeSize.Height);
                PaintEquipmentChangeBadge(graphics, pending, badgeFont,
                    new Rectangle(text.Right - badgeSize.Width, text.Y + (text.Height - height) / 2, badgeSize.Width, height), badgeRadius, caption);
                text.Width -= badgeSize.Width + badgeGap;
            }
            TextRenderer.DrawText(graphics, args.FormattedValue as string ?? "", font, text,
                contrast ? selected ? SystemColors.HighlightText : SystemColors.WindowText : PrimaryTextColor,
                TextFormatFlags.EndEllipsis | TextFormatFlags.VerticalCenter | TextFormatFlags.WordBreak |
                TextFormatFlags.NoPrefix | TextFormatFlags.NoPadding);
            if (grid.Focused && grid.CurrentCellAddress.Y == args.RowIndex && InputChrome.KeyboardInputActive)
                ControlPaint.DrawFocusRectangle(graphics, text);
        }
        args.Handled = true;
    }

    private bool AddAiFlightTemplate(AiFlightEditor editor, string id)
    {
        if (_document is null || editor.TableLocked) return false;
        var entry = TryAddTableEntry(editor.Key, id, "false", editor.Prototype);
        if (entry is null) return false;
        CompleteTableEntryAddition(entry, editor.Entries, linkedStructure: false, selected => SyncAiFlightStructure(editor, entry, selected));
        return true;
    }

    private void RemoveAiFlightTemplate(AiFlightEditor editor, ConfigEntry? entry)
    {
        if (_document is null || entry is null || editor.TableLocked || ShouldLockEntryEditor(entry, out _) ||
            !ConfirmTableEntryRemoval(entry)) return;
        CompleteTableEntryRemoval(entry, editor.Entries, linkedStructure: false, selected => SyncAiFlightStructure(editor, entry, selected));
    }

    private void SyncAiFlightStructure(AiFlightEditor editor, ConfigEntry changed, ConfigEntry? selected)
    {
        if (editor.IsDisposed) RefreshVisibleTableRows(new[] { changed });
        else editor.RefreshStructure(selected);
    }

    private PreviewButton MakeAiFlightNavigationButton(string text, string name, bool topTab, Action open,
        bool useEquipmentSizing = false)
    {
        var useFullSize = topTab || useEquipmentSizing;
        var spacing = Zoomed(useFullSize ? 12 : 10);
        var caption = ManagerLocalization.Translate(text);
        var button = new PreviewButton
        {
            Name = name, Text = caption,
            Font = useFullSize ? GetConfigSectionFont() : GetConfigValueFont(1.1f),
            AutoSize = false,
            Padding = new Padding(spacing, spacing / 2, spacing, spacing / 2),
            Margin = new Padding(0, 0, spacing / 2, 0), MinimumSize = new Size(0, 2 * spacing),
            EquipmentNavigation = true, EquipmentTopTab = topTab,
            RedSelectionAccent = !topTab && text == "Red", AiFlightPalette = true
        };
        StyleButton(button);
        if (useFullSize)
        {
            button.AutoSizeMode = AutoSizeMode.GrowAndShrink;
            button.AutoSize = true;
        }
        else
        {
            button.Size = new Size(TextRenderer.MeasureText(caption, button.Font, Size.Empty, TextFormatFlags.NoPadding).Width + Zoomed(34),
                Math.Max(Zoomed(46), button.Font.Height + Zoomed(14)));
        }
        button.Click += (_, _) => open();
        return button;
    }

    private FlowLayoutPanel MakeAiFlightTabStrip(string accessibleName)
    {
        var tabs = new FlowLayoutPanel
        {
            AccessibleName = accessibleName, AccessibleRole = AccessibleRole.PageTabList,
            Margin = new Padding(0, 0, 0, Zoomed(12)), Padding = new Padding(0, 0, 0, 1)
        };
        tabs.Paint += (_, args) =>
        {
            using var pen = new Pen(AiFlightEdgeColor);
            args.Graphics.DrawLine(pen, 0, tabs.Height - 1, tabs.Width, tabs.Height - 1);
        };
        return tabs;
    }

    internal sealed class ManagerSectionTabs : Panel
    {
        private readonly MainForm _owner;
        private readonly FlowLayoutPanel _navigation;
        private readonly Panel _pages;
        private Control? _trailingAction;
        private bool _layingOut;
        private readonly List<(Control Page, PreviewButton Tab)> _entries = [];
        private int _selected = -1;

        internal ManagerSectionTabs(MainForm owner, string accessibleName)
        {
            _owner = owner;
            Margin = Padding.Empty;
            SetStyle(ControlStyles.OptimizedDoubleBuffer, true);
            _navigation = owner.MakeAiFlightTabStrip(accessibleName);
            _pages = new Panel { Margin = Padding.Empty };
            Controls.Add(_navigation);
            Controls.Add(_pages);
        }

        internal int PageCount => _entries.Count;
        internal Control? SelectedTab => _selected < 0 ? null : _entries[_selected].Page;
        internal event EventHandler? Selecting;
        internal event EventHandler? SelectedIndexChanged;

        internal int SelectedIndex
        {
            get => _selected;
            set
            {
                if (_entries.Count == 0) return;
                var next = Math.Clamp(value, 0, _entries.Count - 1);
                if (next == _selected) return;
                Selecting?.Invoke(this, EventArgs.Empty);
                if (_selected >= 0)
                {
                    var previous = _entries[_selected];
                    previous.Page.Hide();
                    previous.Tab.SelectionEmphasis = previous.Tab.TabStop = false;
                }
                _selected = next;
                var selected = _entries[next];
                selected.Page.Show();
                selected.Tab.SelectionEmphasis = selected.Tab.TabStop = true;
                SelectedIndexChanged?.Invoke(this, EventArgs.Empty);
                _pages.PerformLayout();
                selected.Page.PerformLayout();
            }
        }

        internal void AddPage(Control page, string name)
        {
            var index = _entries.Count;
            var tab = _owner.MakeAiFlightNavigationButton(page.Text, name, topTab: true, () => SelectedIndex = index);
            tab.AccessibleRole = AccessibleRole.PageTab;
            tab.TabStop = false;
            tab.PreviewKeyDown += (_, args) =>
            {
                if (args.KeyCode is Keys.Left or Keys.Right or Keys.Home or Keys.End)
                    args.IsInputKey = true;
            };
            tab.KeyDown += (_, args) =>
            {
                var target = args.KeyCode switch
                {
                    Keys.Left => (SelectedIndex + PageCount - 1) % PageCount,
                    Keys.Right => (SelectedIndex + 1) % PageCount,
                    Keys.Home => 0,
                    Keys.End => PageCount - 1,
                    _ => -1
                };
                if (target < 0) return;
                SelectAndFocus(target);
                args.Handled = true;
            };
            page.TextChanged += (_, _) =>
            {
                tab.Text = page.Text;
                PerformLayout();
            };
            page.Dock = DockStyle.Fill;
            page.Hide();
            _entries.Add((page, tab));
            _navigation.Controls.Add(tab);
            _pages.Controls.Add(page);
            if (_selected < 0) SelectedIndex = 0;
            PerformLayout();
        }

        internal void AddTrailingAction(Control action)
        {
            _trailingAction = action;
            Controls.Add(action);
            action.SizeChanged += (_, _) => PerformLayout();
            PerformLayout();
        }

        protected override void OnLayout(LayoutEventArgs levent)
        {
            base.OnLayout(levent);
            if (_navigation is null || _layingOut) return;
            _layingOut = true;
            try
            {
                var padding = _owner.Zoomed(6);
                var actionWidth = _trailingAction is { Visible: true } action ? action.Width + padding : 0;
                var tabWidth = Math.Max(1, ClientSize.Width - actionWidth);
                var tabsHeight = _navigation.GetPreferredSize(new Size(tabWidth, 0)).Height;
                var headerHeight = Math.Max(tabsHeight, _trailingAction?.Height ?? 0);
                _navigation.SetBounds(0, 0, tabWidth, headerHeight);
                if (_trailingAction is not null)
                    _trailingAction.Location = new Point(Math.Max(0, ClientSize.Width - _trailingAction.Width), 0);
                var contentTop = headerHeight + _navigation.Margin.Bottom;
                _pages.SetBounds(0, contentTop, ClientSize.Width, Math.Max(0, ClientSize.Height - contentTop));
                _pages.PerformLayout();
            }
            finally { _layingOut = false; }
        }

        protected override bool ProcessCmdKey(ref Message msg, Keys keyData)
        {
            if (_entries.Count > 1 && keyData is (Keys.Control | Keys.Tab) or (Keys.Control | Keys.Shift | Keys.Tab))
            {
                var step = (keyData & Keys.Shift) == 0 ? 1 : -1;
                SelectAndFocus((SelectedIndex + PageCount + step) % PageCount);
                return true;
            }
            return base.ProcessCmdKey(ref msg, keyData);
        }

        private void SelectAndFocus(int index)
        {
            SelectedIndex = index;
            _entries[index].Tab.Focus();
        }
    }

    private sealed class AiFlightRoleView : Panel
    {
        private readonly MainForm _owner;
        private readonly FlowLayoutPanel _tabsRow;
        private readonly WarehouseCard _card;
        private readonly Panel _viewport;
        private readonly Dictionary<string, PreviewButton> _tabs = new(StringComparer.Ordinal);
        private readonly Dictionary<(string Role, bool Blue), AiFlightEditor> _byRole = new();
        private AiFlightEditor? _current;
        internal Dictionary<string, AiFlightEditor> Editors { get; } = new(StringComparer.Ordinal);

        internal AiFlightRoleView(MainForm owner)
        {
            _owner = owner;
            Dock = DockStyle.Top;
            Margin = Padding.Empty;
            SetStyle(ControlStyles.OptimizedDoubleBuffer, true);

            _tabsRow = owner.MakeAiFlightTabStrip(ManagerLocalization.Translate("Flight role"));
            foreach (var (label, _, _) in AiFlightRoles)
            {
                var button = owner.MakeAiFlightNavigationButton(label, "AiFlightRole:" + label, topTab: true,
                    () => Open(label, _owner._aiFlightBlue));
                _tabs.Add(label, button);
                _tabsRow.Controls.Add(button);
            }
            _card = new WarehouseCard(owner.Zoomed(8), shaded: true)
            {
                AutoSize = false, Dock = DockStyle.None, Padding = new Padding(owner.Zoomed(16)), RowCount = 1,
                OutlineColor = AiFlightEdgeColor
            };
            _card.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
            _viewport = new Panel { Dock = DockStyle.Top, Margin = Padding.Empty };
            _card.Controls.Add(_viewport, 0, 0);
            Controls.Add(_tabsRow);
            Controls.Add(_card);
            ClientSizeChanged += (_, _) => LayoutContent();
            VisibleChanged += (_, _) => LayoutContent();
        }

        internal void Bind(Dictionary<string, OptionsMarkerTarget> targets)
        {
            SuspendLayout();
            _card.SuspendLayout();
            try
            {
                Editors.Clear();
                _byRole.Clear();
                foreach (var target in targets.Values)
                {
                    if (target.Editor is not AiFlightEditor editor) continue;
                    editor.RoleView = this;
                    Editors.Add(editor.Key, editor);
                    _byRole.Add((editor.Role, editor.Blue), editor);
                    if (editor.Parent != _viewport) _viewport.Controls.Add(editor);
                }
                foreach (var tab in _tabs)
                    tab.Value.Visible = _byRole.ContainsKey((tab.Key, false)) || _byRole.ContainsKey((tab.Key, true));
                _measuredTabWidth = -1;
                foreach (var editor in Editors.Values)
                    editor.BindCoalitions(_byRole.ContainsKey((editor.Role, false)), _byRole.ContainsKey((editor.Role, true)));
                if (_current is { IsDisposed: true } removed)
                {
                    _tabs[removed.Role].SelectionEmphasis = false;
                    _current = null;
                }

                var role = _owner._aiFlightRole;
                if (role is null || !_byRole.ContainsKey((role, false)) && !_byRole.ContainsKey((role, true)))
                    role = AiFlightRoles.First(candidate => _byRole.ContainsKey((candidate.Label, false)) ||
                        _byRole.ContainsKey((candidate.Label, true))).Label;
                Open(role, _owner._aiFlightBlue);
                LayoutContent();
            }
            finally
            {
                _card.ResumeLayout(false);
                ResumeLayout(false);
            }
        }

        internal void Open(string role, bool blue)
        {
            var next = _byRole.GetValueOrDefault((role, blue)) ?? _byRole.GetValueOrDefault((role, !blue));
            if (next is null || ReferenceEquals(_current, next)) return;
            var hadRail = _current?.Heading.Controls["OptionsChangedMarker"]?.Visible == true;
            _owner._aiFlightRole = role;
            _owner._aiFlightBlue = next.Blue;
            var redrawHandle = _card.Visible && _card.IsHandleCreated ? _card.Handle : IntPtr.Zero;
            if (redrawHandle != IntPtr.Zero) SendZoomRedrawMessage(redrawHandle, 0x000B, IntPtr.Zero, IntPtr.Zero);
            try
            {
                EditorSection.RunLayoutPass(() =>
                {
                    SuspendLayout();
                    _card.SuspendLayout();
                    _viewport.SuspendLayout();
                    try
                    {
                        if (_current is { IsDisposed: false } previous)
                        {
                            previous.SizeChanged -= ResizeViewport;
                            previous.Visible = false;
                            if (previous.Role != role)
                            {
                                _tabs[previous.Role].SelectionEmphasis = false;
                            }
                        }
                        _current = next;
                        _tabs[role].SelectionEmphasis = true;
                        next.Width = _viewport.ClientSize.Width;
                        next.Visible = true;
                        next.PerformLayout();
                        next.BringToFront();
                    }
                    finally
                    {
                        try
                        {
                            _viewport.ResumeLayout(true);
                            // A first-visit editor still has its default height until its dock layout finishes.
                            ResizeViewport(next, EventArgs.Empty);
                            next.SizeChanged += ResizeViewport;
                        }
                        finally
                        {
                            _card.ResumeLayout(true);
                            ResumeLayout(true);
                        }
                    }
                });
            }
            finally
            {
                if (redrawHandle != IntPtr.Zero)
                {
                    SendZoomRedrawMessage(redrawHandle, 0x000B, new IntPtr(1), IntPtr.Zero);
                    _card.Invalidate(true);
                }
                if (hadRail || next.Heading.Controls["OptionsChangedMarker"]?.Visible == true)
                    Parent?.Invalidate();
            }

            PresentImportedNewRows();
        }

        internal HashSet<string> UpdateImportedNewMarkers(IReadOnlySet<string> activeKeys)
        {
            var handledKeys = new HashSet<string>(StringComparer.Ordinal);
            var newTables = new HashSet<string>(StringComparer.Ordinal);
            foreach (var editor in Editors.Values)
            {
                if (activeKeys.Contains(editor.Key))
                {
                    handledKeys.Add(editor.Key);
                    newTables.Add(editor.Key);
                }
                foreach (var entry in editor.Entries)
                {
                    if (!activeKeys.Contains(entry.DisplayKey)) continue;
                    handledKeys.Add(entry.DisplayKey);
                    newTables.Add(editor.Key);
                }
            }

            foreach (var (role, red, blue) in AiFlightRoles)
            {
                var redNew = newTables.Contains(red);
                var blueNew = blue is not null && newTables.Contains(blue);
                _tabs[role].ImportedNewIndicator = redNew || blueNew;
                _byRole.GetValueOrDefault((role, false))?.UpdateImportedNewCoalitions(redNew, blueNew);
                _byRole.GetValueOrDefault((role, true))?.UpdateImportedNewCoalitions(redNew, blueNew);
            }
            return handledKeys;
        }

        internal void PresentImportedNewRows()
        {
            if (_current is not { } editor || !Visible || _owner._loadingForm ||
                _owner._startupPreparationPending || _owner._deferCategoryPresentation || _owner._updatesPanel is { Visible: true } ||
                !_owner._newCategoryVisibility.TryGetValue(AiFlightsCategory, out var visible)) return;

            editor.PresentImportedNewRows(visible.EntryKeys);
        }

        internal void UpdateRoleNotices(List<OptionNotice>? notices)
        {
            foreach (var (role, red, blue) in AiFlightRoles)
            {
                var tab = _tabs[role];
                tab.OptionsChangedIndicator = notices?.Any(notice => notice.Block.Key == red || notice.Block.Key == blue) == true;
            }
        }

        private void ResizeViewport(object? sender, EventArgs args)
        {
            if (!ReferenceEquals(sender, _current)) return;
            LayoutContent();
        }

        private int _measuredTabWidth = -1;
        private int _tabHeight;
        private bool _layingOut;

        private void LayoutContent()
        {
            if (_layingOut || _current is null) return;
            _layingOut = true;
            try
            {
                var width = ClientSize.Width;
                if (_measuredTabWidth != width)
                {
                    _measuredTabWidth = width;
                    _tabHeight = _tabsRow.GetPreferredSize(new Size(Math.Max(1, width), 0)).Height;
                    _tabsRow.SetBounds(0, 0, width, _tabHeight);
                }
                var cardTop = _tabHeight + _tabsRow.Margin.Bottom;
                _card.SetBounds(0, cardTop, width, _card.Height);
                _viewport.Height = _current.Height;
                _card.Height = _viewport.Height + _card.Padding.Vertical;
                Height = _card.Bottom;
            }
            finally { _layingOut = false; }
        }

        internal void ApplyFlightPalette()
        {
            BackColor = _tabsRow.BackColor = AiFlightPageColor;
            _viewport.BackColor = _card.BackColor = AiFlightPanelColor;
            _card.OutlineColor = AiFlightEdgeColor;
            if (Parent is { } category)
            {
                category.BackColor = AiFlightPageColor;
                if (category.Controls[0] is Label title)
                {
                    title.BackColor = AiFlightPageColor;
                    title.ForeColor = AiFlightTextColor;
                }
            }
        }
    }

    private sealed class AiFlightEditor : TableLayoutPanel
    {
        private sealed record Template(ConfigEntry Entry, string Label, bool Visible)
        {
            internal bool Enabled { get; set; }
            internal bool Locked { get; set; }
            internal int MatchIndex { get; set; } = -1;
            internal int MeasuredWidth { get; set; }
            internal int MeasuredHeight { get; set; }
        }

        private readonly MainForm _owner;
        private readonly TextBox _search;
        private readonly TextBox _customId;
        private readonly Control _customRow;
        private readonly PreviewButton _add;
        private readonly PreviewButton _remove;
        private readonly PreviewButton _red;
        private readonly PreviewButton _blue;
        private readonly AiFlightLockLabel _lock;
        private readonly WarehouseCard _checklist;
        private readonly SmoothDataGridView _grid;
        private readonly Label _count;
        private readonly Dictionary<ConfigEntry, Template> _byEntry = new(ReferenceEqualityComparer.Instance);
        private readonly Dictionary<string, Template> _byKey = new(StringComparer.Ordinal);
        private readonly List<Template> _templates = [];
        private readonly List<Template> _matched = [];
        private int _visibleCount;
        private int _enabledCount;
        private Template? _selected;
        private bool _tableLocked;
        private bool _syncingSelection;
        private string _query = "";

        internal string Key { get; }
        internal string Role { get; }
        internal bool Blue { get; }
        internal List<ConfigEntry> Entries { get; }
        internal ConfigEntry Prototype { get; }
        internal AiFlightRoleView RoleView { private get; set; } = null!;
        internal bool TableLocked => _tableLocked;

        internal AiFlightEditor(MainForm owner, DesignerItem item)
        {
            _owner = owner;
            Key = item.Key;
            (Role, _, _) = AiFlightRoles.First(role => role.Red == Key || role.Blue == Key);
            Blue = Key.StartsWith("Blue", StringComparison.Ordinal);
            Entries = [.. item.Entries];
            Prototype = item.Entries[0];
            var sourceHeading = (Blue ? "Blue " : "Red ") + Role + " templates";
            AccessibleName = Blue
                ? ManagerLocalization.Translate("Blue {0} templates", ManagerLocalization.Translate(Role))
                : ManagerLocalization.Translate("Red {0} templates", ManagerLocalization.Translate(Role));
            AutoSize = true;
            AutoSizeMode = AutoSizeMode.GrowAndShrink;
            Dock = DockStyle.Top;
            Margin = Padding.Empty;
            ColumnCount = 1;
            ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
            Visible = false;
            SuspendLayout();

            var header = new FlowLayoutPanel { AutoSize = true, Anchor = AnchorStyles.Left | AnchorStyles.Right, Margin = Padding.Empty };
            var heading = new Label { Text = AccessibleName, AutoSize = true, Font = owner.ConfigSectionHeadingFont,
                Margin = new Padding(0, 0, owner.Zoomed(6), 0) };
            CenterEditorHeaderControl(heading);
            header.Controls.Add(heading);
            if (owner._activeImportedNewEntryKeys.Contains(Key)) header.Controls.Add(owner.MakeNewBadgeLabel());
            var helpText = Entries.FirstOrDefault(entry => !string.IsNullOrWhiteSpace(entry.ParentDescription))?.ParentDescription;
            if (!string.IsNullOrWhiteSpace(helpText))
            {
                var help = owner.MakeHelpButton(sourceHeading, helpText, Key);
                CenterEditorHeaderControl(help);
                header.Controls.Add(help);
            }

            var titleRow = new TableLayoutPanel { ColumnCount = 2, RowCount = 1, Dock = DockStyle.Fill,
                Margin = new Padding(0, 0, 0, owner.Zoomed(12)) };
            titleRow.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
            titleRow.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
            titleRow.Controls.Add(header, 0, 0);
            var teams = new FlowLayoutPanel { AutoSize = true, WrapContents = false, Margin = Padding.Empty,
                Anchor = AnchorStyles.Right, AccessibleName = ManagerLocalization.Translate("Coalition") };
            _red = owner.MakeAiFlightNavigationButton("Red", "AiFlightCoalition:Red", false, () => OpenCoalition(false), useEquipmentSizing: true);
            _blue = owner.MakeAiFlightNavigationButton("Blue", "AiFlightCoalition:Blue", false, () => OpenCoalition(true), useEquipmentSizing: true);
            _red.SelectionEmphasis = !Blue;
            _blue.SelectionEmphasis = Blue;
            _red.AccessibleDescription = !Blue ? ManagerLocalization.Translate("Selected") : null;
            _blue.AccessibleDescription = Blue ? ManagerLocalization.Translate("Selected") : null;
            teams.Controls.Add(_red);
            teams.Controls.Add(_blue);
            titleRow.Controls.Add(teams, 1, 0);
            AddRow(titleRow);
            var titleHeight = RowStyles[0];
            titleHeight.SizeType = SizeType.Absolute;
            void SizeTitleRow() => titleHeight.Height = Math.Max(_red.Height, _blue.Height) + titleRow.Margin.Vertical;
            _red.SizeChanged += (_, _) => SizeTitleRow();
            _blue.SizeChanged += (_, _) => SizeTitleRow();
            SizeTitleRow();

            _lock = new AiFlightLockLabel(owner.Zoomed(5)) { Name = "AiFlightLock", AutoSize = true, Anchor = AnchorStyles.Left,
                Font = owner.GetConfigValueFont(.6f), Margin = new Padding(0, 0, 0, owner.Zoomed(9)),
                Padding = new Padding(owner.Zoomed(9), owner.Zoomed(4), owner.Zoomed(9), owner.Zoomed(4)), Visible = false };
            AddRow(_lock);

            _search = new ConfigSearchSurface.CueTextBox { Name = "AiFlightSearch:" + Key, AccessibleName = ManagerLocalization.Translate("Search templates"),
                CueText = ManagerLocalization.Translate("Search by aircraft or template ID"),
                Text = owner._aiFlightSearchTexts.GetValueOrDefault(Key, "") };
            _query = _search.Text.Trim();
            _customId = new TextBox { AccessibleName = ManagerLocalization.Translate("Template ID"), PlaceholderText = ManagerLocalization.Translate("Exact template ID") };
            _add = owner.MakeWarehouseActionButton(ManagerLocalization.Translate("+ Add template"), () =>
            {
                _customRow!.Visible = !_customRow.Visible;
                if (_customRow.Visible) _customId.Focus();
            }, equipmentAction: true);
            AddRow(MakeInputRow(_search, _add));
            var addCustom = owner.MakeWarehouseActionButton(ManagerLocalization.Translate("Add"), SubmitCustom, equipmentAction: true);
            var cancel = owner.MakeWarehouseActionButton(ManagerLocalization.Translate("Cancel"), CloseCustom, equipmentAction: true);
            _customRow = MakeInputRow(_customId, addCustom, cancel);
            _customRow.Visible = false;
            AddRow(_customRow);
            _customId.KeyDown += (_, args) =>
            {
                if (args.KeyCode is not (Keys.Enter or Keys.Escape)) return;
                args.Handled = args.SuppressKeyPress = true;
                if (args.KeyCode == Keys.Escape) CloseCustom();
                else SubmitCustom();
            };

            (_checklist, _grid, _count) = MakeChecklist();
            AddRow(_checklist);
            AddRow(owner.MakeEquipmentListResizeGrip(_grid, null, this, AiFlightDefaultRows,
                preferenceKey: "AiFlightDisabled:" + Key));

            _remove = owner.MakeWarehouseActionButton(ManagerLocalization.Translate("Remove selected"), () => owner.RemoveAiFlightTemplate(this, _selected?.Entry),
                equipmentAction: true);
            _remove.Enabled = false;
            var actions = new FlowLayoutPanel { AutoSize = true, Dock = DockStyle.Top, Margin = new Padding(0, owner.Zoomed(10), 0, 0) };
            actions.Controls.Add(_remove);
            _selectionDetails = new Label { AutoSize = true, Anchor = AnchorStyles.Left, Margin = new Padding(owner.Zoomed(6), 0, 0, 0) };
            actions.Controls.Add(_selectionDetails);
            AddRow(actions);

            _search.TextChanged += (_, _) =>
            {
                if (_search.Text.Length == 0) owner._aiFlightSearchTexts.Remove(Key);
                else owner._aiFlightSearchTexts[Key] = _search.Text;
                Filter();
            };
            LoadTemplates();
            ResumeLayout(false);
        }

        private readonly Label _selectionDetails;

        internal FlowLayoutPanel Heading => (FlowLayoutPanel)((TableLayoutPanel)GetControlFromPosition(0, 0)!).GetControlFromPosition(0, 0)!;

        internal void BindCoalitions(bool red, bool blue)
        {
            _red.Enabled = red;
            _blue.Enabled = blue;
        }

        internal void UpdateImportedNewCoalitions(bool red, bool blue)
        {
            _red.ImportedNewIndicator = red;
            _blue.ImportedNewIndicator = blue;
        }

        internal void PresentImportedNewRows(IReadOnlySet<string> pending)
        {
            var displayed = new List<string>();
            if (pending.Contains(Key)) displayed.Add(Key);

            Template? first = null;
            foreach (var row in _matched)
            {
                if (!pending.Contains(row.Entry.DisplayKey)) continue;
                first ??= row;
                displayed.Add(row.Entry.DisplayKey);
            }
            if (displayed.Count == 0) return;

            if (first is not null && !_grid.Rows[first.MatchIndex].Displayed)
                RestoreFirstDisplayedRowIndex(_grid, first.MatchIndex);
            _owner.AcknowledgeImportedNewKeys(displayed);
            _owner._categoryList.Invalidate();
        }

        internal void OpenCoalition(bool blue) => RoleView.Open(Role, blue);

        private void AddRow(Control control)
        {
            var index = RowCount++;
            RowStyles.Add(new RowStyle(SizeType.AutoSize));
            Controls.Add(control, 0, index);
        }

        private TableLayoutPanel MakeInputRow(TextBox input, PreviewButton action, PreviewButton? cancel = null)
        {
            var frame = new ConfigSearchSurface(input, isSearch: false) { Dock = DockStyle.Fill, Margin = new Padding(0, 0, _owner.Zoomed(8), 0) };
            _owner.ApplyConfigInputMetrics(frame);
            var row = new TableLayoutPanel { ColumnCount = cancel is null ? 2 : 3, RowCount = 1, Dock = DockStyle.Top,
                Height = Math.Max(_owner.Zoomed(42), action.PreferredSize.Height), Margin = new Padding(0, 0, 0, _owner.Zoomed(9)) };
            row.RowStyles.Add(new RowStyle(SizeType.Percent, 100));
            row.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
            row.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
            action.Dock = DockStyle.Fill;
            action.Margin = Padding.Empty;
            row.Controls.Add(frame, 0, 0);
            row.Controls.Add(action, 1, 0);
            if (cancel is not null)
            {
                row.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
                cancel.Dock = DockStyle.Fill;
                cancel.Margin = new Padding(_owner.Zoomed(6), 0, 0, 0);
                row.Controls.Add(cancel, 2, 0);
            }
            return row;
        }

        private void SubmitCustom()
        {
            if (_tableLocked || string.IsNullOrWhiteSpace(_customId.Text)) return;
            if (_owner.AddAiFlightTemplate(this, _customId.Text.Trim()))
            {
                _customId.Clear();
                CloseCustom();
            }
        }

        private void CloseCustom()
        {
            _customRow.Visible = false;
            _add.Focus();
        }

        private (WarehouseCard Pane, SmoothDataGridView Grid, Label Count) MakeChecklist()
        {
            var pane = new WarehouseCard(1, shaded: true) { Padding = new Padding(1), RowCount = 2 };
            pane.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
            pane.RowStyles.Add(new RowStyle(SizeType.AutoSize));
            pane.RowStyles.Add(new RowStyle(SizeType.AutoSize));
            var rowFont = _owner.GetGridFont(.6f);
            var headingFont = _owner.GetGridFont(.6f, FontStyle.Bold);
            var enabledCaption = ManagerLocalization.Translate("Enabled");
            var templateCaption = ManagerLocalization.Translate("Template");
            var checkColumnWidth = TextRenderer.MeasureText(enabledCaption, headingFont, Size.Empty, TextFormatFlags.NoPadding).Width + _owner.Zoomed(22);
            var heading = new TableLayoutPanel { ColumnCount = 3, Dock = DockStyle.Top, Height = Math.Max(_owner.Zoomed(36), rowFont.Height + _owner.Zoomed(8)),
                Margin = Padding.Empty, Padding = new Padding(_owner.Zoomed(9), 0, _owner.Zoomed(10), 0) };
            heading.Paint += (_, args) =>
            {
                using var line = new Pen(BorderColor);
                args.Graphics.DrawLine(line, 0, heading.Height - 1, heading.Width, heading.Height - 1);
                var divider = heading.Width - heading.Padding.Right - checkColumnWidth;
                args.Graphics.DrawLine(line, divider, 0, divider, heading.Height - 1);
            };
            heading.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
            heading.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
            heading.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, checkColumnWidth));
            heading.Controls.Add(new Label { Text = templateCaption, AutoSize = true, Anchor = AnchorStyles.Left,
                Font = headingFont, Margin = Padding.Empty }, 0, 0);
            var count = new Label { Name = "AiFlightCount", Anchor = AnchorStyles.Right, Font = rowFont, TextAlign = ContentAlignment.MiddleRight,
                Margin = new Padding(0, 0, _owner.Zoomed(10), 0) };
            heading.Controls.Add(count, 1, 0);
            heading.Controls.Add(new Label { Text = enabledCaption, Dock = DockStyle.Fill, TextAlign = ContentAlignment.MiddleCenter,
                Font = headingFont, Margin = Padding.Empty }, 2, 0);
            pane.Controls.Add(heading, 0, 0);

            var rows = _matched;
            var grid = _owner.MakeEquipmentChoiceGrid("AiFlightChecklist:" + Key, ManagerLocalization.Translate("AI flight templates"),
                virtualMode: true, dcsId: (_, index) => (uint)index < (uint)rows.Count ? rows[index].Entry.Key : null,
                pendingStatus: (_, index) =>
                {
                    if ((uint)index >= (uint)rows.Count) return null;
                    var template = rows[index];
                    var wasEnabled = template.Entry.OriginalValueText.Equals("true", StringComparison.OrdinalIgnoreCase);
                    if (template.Enabled != wasEnabled) return template.Enabled ? "ADDED" : "REMOVED";
                    return _owner.IsImportedNewEntryHighlighted(template.Entry) ? "NEW" : null;
                },
                flightTemplateCanToggle: index => (uint)index < (uint)rows.Count && !_tableLocked && !rows[index].Locked,
                flightTemplateIsSelected: index => _selected?.MatchIndex == index);
            grid.Columns[0].HeaderText = enabledCaption;
            grid.Columns[0].Width = checkColumnWidth;
            grid.Columns[0].DisplayIndex = 1;
            grid.Columns[1].HeaderText = templateCaption;
            var scrollbar = grid.Controls.OfType<VScrollBar>().Single();
            void AlignHeading()
            {
                var reserve = scrollbar.Visible ? scrollbar.Width : 0;
                if (heading.Padding.Right == reserve) return;
                heading.Padding = new Padding(heading.Padding.Left, 0, reserve, 0);
                heading.Invalidate();
            }
            scrollbar.VisibleChanged += (_, _) => AlignHeading();
            scrollbar.SizeChanged += (_, _) => AlignHeading();
            AlignHeading();
            grid.RowTemplate.Height = Math.Max(_owner.Zoomed(33), rowFont.Height + _owner.Zoomed(8));
            grid.CellValueNeeded += (_, args) =>
            {
                if ((uint)args.RowIndex < (uint)rows.Count)
                    args.Value = args.ColumnIndex == 0 ? rows[args.RowIndex].Enabled : rows[args.RowIndex].Label;
            };
            grid.RowHeightInfoNeeded += (_, args) =>
            {
                if ((uint)args.RowIndex >= (uint)rows.Count) return;
                var width = grid.Columns[1].Width;
                if (width < _owner.Zoomed(90)) return;
                var template = rows[args.RowIndex];
                if (template.MeasuredWidth != width)
                {
                    template.MeasuredWidth = width;
                    var text = TextRenderer.MeasureText(template.Label, rowFont,
                        new Size(Math.Max(1, width - _owner.Zoomed(14)), int.MaxValue), TextFormatFlags.WordBreak | TextFormatFlags.NoPadding | TextFormatFlags.NoPrefix);
                    template.MeasuredHeight = Math.Max(grid.RowTemplate.Height, text.Height + _owner.Zoomed(8));
                }
                args.Height = template.MeasuredHeight;
            };
            var updateHeightPending = false;
            grid.ColumnWidthChanged += (_, args) =>
            {
                if (args.Column.Index != 1 || grid.RowCount == 0 || !grid.IsHandleCreated || updateHeightPending) return;
                updateHeightPending = true;
                grid.BeginInvoke(() =>
                {
                    updateHeightPending = false;
                    if (!grid.IsDisposed && grid.RowCount != 0) grid.UpdateRowHeightInfo(0, true);
                });
            };
            WireEquipmentChoiceToggle(grid, ToggleTemplate, checkboxOnly: true);
            grid.EquipmentRowToggleAvailable = index => (uint)index < (uint)rows.Count && !_tableLocked && !rows[index].Locked;
            grid.CellClick += (_, args) =>
            {
                if (args.ColumnIndex != 0 && (uint)args.RowIndex < (uint)rows.Count) Select(rows[args.RowIndex]);
            };
            grid.CurrentCellChanged += (_, _) =>
            {
                var index = grid.CurrentCellAddress.Y;
                if (!_syncingSelection && InputChrome.KeyboardInputActive &&
                    grid.ContainsFocus && (uint)index < (uint)rows.Count) Select(rows[index]);
            };
            var noTemplates = ManagerLocalization.Translate("No templates");
            var noMatches = ManagerLocalization.Translate("No matches");
            grid.Paint += (_, args) =>
            {
                if (rows.Count > 0) return;
                var message = _query.Length == 0 ? noTemplates : noMatches;
                TextRenderer.DrawText(args.Graphics, message, rowFont, new Point(_owner.Zoomed(8), _owner.Zoomed(8)), AiFlightMutedColor,
                    TextFormatFlags.NoPadding);
            };
            pane.Controls.Add(grid, 0, 1);
            return (pane, grid, count);
        }

        private void LoadTemplates()
        {
            _templates.Clear();
            _byEntry.Clear();
            _byKey.Clear();
            _visibleCount = _enabledCount = 0;
            foreach (var entry in Entries)
            {
                var template = new Template(entry, GetTableRowDisplayName(entry), _owner.IsTableRowVisible(entry))
                {
                    Enabled = IsTrue(entry),
                    Locked = _owner.ShouldLockEntryEditor(entry, out _)
                };
                _templates.Add(template);
                _byEntry.Add(entry, template);
                _byKey.TryAdd(entry.DisplayKey, template);
                if (template.Visible)
                {
                    _visibleCount++;
                    if (template.Enabled) _enabledCount++;
                }
            }
            _count.Size = TextRenderer.MeasureText(ManagerLocalization.Translate("{0} / {1} enabled", _visibleCount, _visibleCount), _count.Font);
            UpdateCount();
            if (_selected is not null) _selected = _byEntry.GetValueOrDefault(_selected.Entry);
            ApplyLock();
            ApplyFilter();
        }

        internal void Reconcile(IReadOnlyList<ConfigEntry> entries)
        {
            if (!ReferenceEquals(Entries, entries) && !Entries.SequenceEqual(entries))
            {
                Entries.Clear();
                Entries.AddRange(entries);
            }
            if (Entries.Count != _templates.Count || !_templates.Select(row => row.Entry).SequenceEqual(Entries) ||
                _templates.Any(row => row.Visible != _owner.IsTableRowVisible(row.Entry)))
                LoadTemplates();
        }

        internal void RefreshStructure(ConfigEntry? select = null)
        {
            LoadTemplates();
            if (select is not null && _byEntry.TryGetValue(select, out var target)) RevealTemplate(target);
        }

        internal void RefreshLocks(IReadOnlySet<string> keys)
        {
            if (keys.Contains(Key))
            {
                var wasLocked = _tableLocked;
                ApplyLock();
                foreach (var template in _templates) RefreshRowLock(template);
                if (wasLocked != _tableLocked) _grid.Invalidate();
                return;
            }
            foreach (var key in keys)
                if (_byKey.TryGetValue(key, out var template)) RefreshRowLock(template);
        }

        private void ApplyLock()
        {
            _tableLocked = _owner.ShouldLockTableEditor(Key, out var reason);
            _lock.Text = _tableLocked ? LocalizeLockReason(reason, includePrefix: true).TrimEnd('.') : "";
            _lock.Visible = _tableLocked;
            _add.Enabled = !_tableLocked;
            if (_tableLocked) _customRow.Visible = false;
            UpdateRemove();
        }

        private void RefreshRowLock(Template template)
        {
            var locked = _owner.ShouldLockEntryEditor(template.Entry, out _);
            if (locked == template.Locked) return;
            template.Locked = locked;
            if (template.MatchIndex >= 0) _grid.InvalidateRow(template.MatchIndex);
            if (ReferenceEquals(template, _selected)) UpdateRemove();
        }

        private void Filter()
        {
            var query = _search.Text.Trim();
            if (string.Equals(query, _query, StringComparison.OrdinalIgnoreCase)) return;
            _query = query;
            ApplyFilter();
            RoleView.PresentImportedNewRows();
        }

        private void ApplyFilter()
        {
            _grid.ClearCellHover();
            _matched.Clear();
            foreach (var template in _templates)
            {
                template.MatchIndex = -1;
                if (!template.Visible || !template.Label.Contains(_query, StringComparison.OrdinalIgnoreCase) &&
                    !template.Entry.Key.Contains(_query, StringComparison.OrdinalIgnoreCase)) continue;
                template.MatchIndex = _matched.Count;
                _matched.Add(template);
            }
            if (_selected is { MatchIndex: < 0 }) _selected = null;
            _syncingSelection = true;
            try
            {
                if (_grid.RowCount != _matched.Count) _grid.RowCount = _matched.Count;
                if (_grid.RowCount > 0) _grid.UpdateRowHeightInfo(0, true);
                _grid.Invalidate();
                UpdateSelection();
            }
            finally { _syncingSelection = false; }
        }

        private void ToggleTemplate(int index)
        {
            if (_owner._loadingForm || _tableLocked || (uint)index >= (uint)_matched.Count) return;
            var template = _matched[index];
            if (template.Locked) return;
            _owner.ChangeAiFlightValue(template.Entry, !template.Enabled);
        }

        internal void RefreshEntry(ConfigEntry entry, bool verifyVisibility)
        {
            if (!_byEntry.TryGetValue(entry, out var template))
            {
                Reconcile(_owner.FindChildren(Key));
                return;
            }
            if (verifyVisibility && template.Visible != _owner.IsTableRowVisible(entry))
            {
                LoadTemplates();
                return;
            }
            var enabled = IsTrue(entry);
            if (enabled == template.Enabled) return;
            template.Enabled = enabled;
            if (template.Visible)
            {
                _enabledCount += enabled ? 1 : -1;
                UpdateCount();
            }
            if (template.MatchIndex >= 0) _grid.InvalidateRow(template.MatchIndex);
        }

        private void UpdateCount() => _count.Text = ManagerLocalization.Translate("{0} / {1} enabled", _enabledCount, _visibleCount);

        private void Select(Template template)
        {
            if (_syncingSelection || ReferenceEquals(_selected, template)) return;
            _selected = template;
            _syncingSelection = true;
            try { UpdateSelection(); }
            finally { _syncingSelection = false; }
        }

        private void UpdateSelection()
        {
            if (_selected is { MatchIndex: >= 0 } selected)
            {
                _grid.Rows[selected.MatchIndex].Selected = true;
                _grid.InvalidateRow(selected.MatchIndex);
            }
            else _grid.ClearSelection();
            var id = _selected?.Entry.Key ?? "";
            if (_selectionDetails.Text != id) _selectionDetails.Text = id;
            UpdateRemove();
        }

        private void UpdateRemove() => _remove.Enabled = !_tableLocked && _selected is { Locked: false };

        internal void RevealRow(string rowKey)
        {
            if (_byKey.TryGetValue(rowKey, out var row)) RevealTemplate(row);
        }

        private void RevealTemplate(Template template)
        {
            if (!template.Visible) return;
            if (template.MatchIndex < 0) _search.Clear();
            var index = template.MatchIndex;
            if ((uint)index >= (uint)_grid.RowCount) return;
            _syncingSelection = true;
            try
            {
                _selected = template;
                _grid.CurrentCell = _grid.Rows[index].Cells[1];
                if (!_grid.Rows[index].Displayed) RestoreFirstDisplayedRowIndex(_grid, index);
                UpdateSelection();
                _grid.Focus();
            }
            finally { _syncingSelection = false; }
        }

        internal void ApplyFlightPalette()
        {
            BackColor = AiFlightPanelColor;
            foreach (Control child in Controls)
            {
                if (child != _lock) child.BackColor = AiFlightPanelColor;
            }
            Heading.BackColor = AiFlightPanelColor;
            foreach (Control child in Heading.Controls)
                if (child is Label label)
                {
                    label.BackColor = AiFlightPanelColor;
                    if (label == Heading.Controls[0]) label.ForeColor = AiFlightTextColor;
                }
            _red.Parent!.BackColor = AiFlightPanelColor;
            _lock.BackColor = AiFlightPanelColor;
            _checklist.BackColor = MainBackground;
            _checklist.OutlineColor = IsDarkPalette() ? Color.Black : BorderColor;
            _grid.BackgroundColor = MainBackground;
            var checklistHeading = _count.Parent!;
            checklistHeading.BackColor = HeaderBackground;
            foreach (Control child in checklistHeading.Controls)
            {
                child.BackColor = HeaderBackground;
                child.ForeColor = child == _count ? AiFlightMutedColor : AiFlightTextColor;
            }
            _selectionDetails.ForeColor = AiFlightMutedColor;
            _selectionDetails.BackColor = AiFlightPanelColor;
            foreach (var button in new[] { _red, _blue, _add, _remove })
            {
                button.BackColor = AiFlightButtonColor;
                button.ForeColor = AiFlightTextColor;
                button.AiFlightPalette = true;
                button.FlatAppearance.BorderColor = AiFlightEdgeColor;
            }
            foreach (var frame in EnumerateChildControls<ConfigSearchSurface>(this))
                frame.ApplyPalette(AiFlightButtonColor, AiFlightEdgeColor, PreviewButton.EquipmentBlue, AiFlightMutedColor, AiFlightPanelColor);
        }

        private static bool IsTrue(ConfigEntry entry) => entry.ValueText.Equals("true", StringComparison.OrdinalIgnoreCase);
    }

    private sealed class AiFlightLockLabel(int radius) : Label
    {
        protected override void OnPaint(PaintEventArgs args)
        {
            args.Graphics.SmoothingMode = SmoothingMode.AntiAlias;
            using var shape = ConfigSearchSurface.RoundedRectangle(ClientRectangle, radius);
            var highContrast = SystemInformation.HighContrast;
            using var fill = new SolidBrush(highContrast ? SystemColors.Highlight : AiFlightLockFill);
            args.Graphics.FillPath(fill, shape);
            var textBounds = Rectangle.FromLTRB(Padding.Left, 0, Width - Padding.Right, Height);
            TextRenderer.DrawText(args.Graphics, Text, Font, textBounds,
                highContrast ? SystemColors.HighlightText : AiFlightLockText,
                TextFormatFlags.NoPadding | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPrefix);
        }
    }
}
