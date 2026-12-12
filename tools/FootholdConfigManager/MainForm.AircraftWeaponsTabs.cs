using System.Drawing;
using System.Windows.Forms;

namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    private enum EquipmentTab { Aircraft, Caps, Restrictions, Locations }

    private const string EquipmentTabsName = "AircraftWeaponsTabs";
    private const string StrictInventoryKey = "StrictSmartWeaponsInventory";
    private const string SeparateAircraftKey = "PvPSeparateAircraftLists";
    private const string CapsTableKey = "WarehouseWeaponCaps";
    private EquipmentTab _equipmentTab;
    private bool _equipmentRed;
    private bool _equipmentAllEras;

    private void ArrangeAircraftWeaponsTabs(
        TableLayoutPanel panel, IReadOnlyList<DesignerItem> items,
        Dictionary<string, OptionsMarkerTarget>? targets, bool applyPalette)
    {
        var view = panel.Controls[EquipmentTabsName] as EquipmentTabView;
        if (view is null)
        {
            view = new EquipmentTabView(this, Zoomed(12), GetConfigSectionFont(), ConfigSectionHeadingFont, OpenEquipmentView);
            panel.Controls.Add(view, 0, 1);
        }

        var capsItem = items.FirstOrDefault(item => item.Key == CapsTableKey);
        if (capsItem is not null)
        {
            var rules = ParseVisibleWhenRules(capsItem.StringListTable?.GuiVisibleWhen ?? "");
            view.CachedCapsItem = rules is [(StrictInventoryKey, ["true"])] ? capsItem : null;
        }
        else if (view.CachedCapsItem is { } retained && !EquipmentInventoryEnabled() &&
            targets?.ContainsKey(CapsTableKey) == true)
        {
            items = [.. items, retained];
        }

        var editors = items.Where(item => targets?.ContainsKey(item.Key) == true)
            .ToDictionary(item => item.Key, item => targets![item.Key].Editor, StringComparer.Ordinal);
        view.Editors = editors;
        var location = panel.Controls[WarehouseWeaponEditorName] ?? view.Card.Controls[WarehouseWeaponEditorName];
        view.Locations = location;
        var pvp = IsEquipmentOptionTrue("PvP");
        view.UpdateLocationsAvailability(pvp);
        view.SplitAircraft = pvp && IsEquipmentOptionTrue(SeparateAircraftKey) &&
            editors.Keys.Any(IsBlueEquipmentList) && editors.Keys.Any(IsRedEquipmentList);
        view.AircraftContext = GetEquipmentAircraftContext(pvp, view.SplitAircraft);
        view.EraRestrictionLabel = view.Editors.ContainsKey("restrictedWeaponsVietnam")
            ? ManagerLocalization.Translate("Vietnam") : ManagerLocalization.Translate("Cold War / Gulf War");
        view.HasAllErasRestrictions = editors.ContainsKey("ForbiddWeaponsInAllEra");
        view.HasEraRestrictions = editors.Keys.Any(key => key != "ForbiddWeaponsInAllEra" && IsWarehouseRestrictionList(key));
        view.InventoryEnabled = EquipmentInventoryEnabled();
        CacheEquipmentViews(view, items);

        view.SuspendLayout();
        view.Card.SuspendLayout();
        try
        {
            var row = 4;
            foreach (var (key, editor) in editors)
            {
                if (!ReferenceEquals(editor.Parent, view.Card)) view.Card.Controls.Add(editor);
                var editorRow = key is StrictInventoryKey or SeparateAircraftKey ? 1 : row++;
                view.Card.SetCellPosition(editor, new TableLayoutPanelCellPosition(0, editorRow));
            }
            if (location is not null)
            {
                if (!ReferenceEquals(location.Parent, view.Card)) view.Card.Controls.Add(location);
                view.Card.SetCellPosition(location, new TableLayoutPanelCellPosition(0, row++));
            }
            view.Card.RowCount = row;
            var capsEditor = editors.GetValueOrDefault(CapsTableKey);
            view.BindCapsCount(capsEditor, targets?.GetValueOrDefault(CapsTableKey)?.Title);
            view.BindRestrictions(targets, editors.Keys.Where(IsWarehouseRestrictionList));
            ShowEquipmentView(view);
        }
        finally
        {
            view.Card.ResumeLayout(false);
            view.ResumeLayout(false);
        }
        panel.SetCellPosition(view, new TableLayoutPanelCellPosition(0, 1));
        panel.SetColumnSpan(view, panel.ColumnCount);
        panel.RowCount = 2;
        panel.MinimumSize = new Size(view.MinimumSize.Width + panel.Padding.Horizontal, 0);
        if (applyPalette)
        {
            ApplyThemeToControl(view, restyleButtons: false, configOwner: this);
        }
        LayoutEditorContent(panel, force: true);
        view.PerformLayout();
    }

    private bool IsEquipmentOptionTrue(string key) =>
        _document is not null && ConfigConditions.FindSource(_document, key) is { } entry &&
        ConfigConditions.ValueMatches(entry.ValueText, ["true"]);

    private bool EquipmentInventoryEnabled() =>
        _document is null || ConfigConditions.FindSource(_document, StrictInventoryKey) is not { } entry ||
        ConfigConditions.ValueMatches(entry.ValueText, ["true"]);

    private string GetEquipmentAircraftContext(bool pvp, bool split)
    {
        var value = _document is null ? null : ConfigConditions.FindSource(_document, "Era")?.ValueText;
        var era = value is null ? null : ConfigConditions.Normalize(value) switch
        {
            "Coldwar" => ManagerLocalization.Translate("Cold War"),
            "Gulfwar" => ManagerLocalization.Translate("Gulf War"),
            var other => ManagerLocalization.Translate(other)
        };
        var mode = !pvp ? "PvE" : split ? "PvP" : ManagerLocalization.Translate("PvP · Shared");
        return string.IsNullOrWhiteSpace(era) ? mode : era + " · " + mode;
    }

    private static bool IsBlueEquipmentList(string key) =>
        key == "allowedPlanesModern" || key.StartsWith("allowedPlanesBlue", StringComparison.Ordinal);

    private static bool IsRedEquipmentList(string key) =>
        key.StartsWith("allowedPlanesRed", StringComparison.Ordinal);

    private static bool IsEquipmentCapsSetting(string key) => key is StrictInventoryKey or CapsTableKey;

    // Route existing settings by key without rewriting the source section.
    private static string GetConfigDisplayCategory(string key, string sourceCategory) =>
        IsEquipmentCapsSetting(key) ? WarehouseWeaponCategory : sourceCategory;

    private static EquipmentTab EquipmentTabFor(string key) => key switch
    {
        WarehouseWeaponEditorName => EquipmentTab.Locations,
        _ when IsEquipmentCapsSetting(key) => EquipmentTab.Caps,
        _ when IsWarehouseRestrictionList(key) => EquipmentTab.Restrictions,
        _ => EquipmentTab.Aircraft
    };

    private void OpenEquipmentView(EquipmentTabView view, EquipmentTab tab, bool? red = null, bool? allEras = null)
    {
        if (_equipmentTab == tab && (red ?? _equipmentRed) == _equipmentRed &&
            (allEras ?? _equipmentAllEras) == _equipmentAllEras) return;
        _equipmentTab = tab;
        if (red.HasValue) _equipmentRed = red.Value;
        if (allEras.HasValue) _equipmentAllEras = allEras.Value;
        UpdateEquipmentLayout(view, () => ShowEquipmentView(view), resetScroll: true);
        if (_document is not null && _pendingNewItemStore.Configs.ContainsKey(_document.Path))
            AcknowledgeDisplayedBucketNewItems(WarehouseWeaponCategory, VisibleEquipmentItems(view));
    }

    private void RevealEquipmentTab(Control target)
    {
        if (_formHost.Controls.Count == 0 || _formHost.Controls[0] is not TableLayoutPanel panel ||
            panel.Controls[EquipmentTabsName] is not EquipmentTabView view || !view.Contains(target)) return;
        var editor = view.Editors.FirstOrDefault(item => item.Value == target || item.Value.Contains(target));
        if (editor.Key is null)
        {
            if (view.AllowLocations && view.Locations is not null &&
                (target == view.Locations || view.Locations.Contains(target)))
                OpenEquipmentView(view, EquipmentTab.Locations);
            return;
        }
        var key = editor.Key;
        if (view.ActiveGroup.Any(item => item.Item.Key == key)) return;
        OpenEquipmentView(view, EquipmentTabFor(key),
            IsRedEquipmentList(key) ? true : IsBlueEquipmentList(key) ? false : null,
            IsWarehouseRestrictionList(key) ? key == "ForbiddWeaponsInAllEra" : null);
    }

    private void CacheEquipmentViews(EquipmentTabView view, IReadOnlyList<DesignerItem> items)
    {
        view.Groups.Clear();
        view.ActiveGroup = [];
        foreach (var item in items)
        {
            if (!view.Editors.TryGetValue(item.Key, out var editor)) continue;
            var tab = EquipmentTabFor(item.Key);
            var bothCoalitions = tab == EquipmentTab.Aircraft && view.SplitAircraft;
            if (bothCoalitions && (IsBlueEquipmentList(item.Key) || IsRedEquipmentList(item.Key)))
                AddItem((tab, IsRedEquipmentList(item.Key)), item, editor);
            else if (tab == EquipmentTab.Restrictions && view.HasEraRestrictions && view.HasAllErasRestrictions)
                AddItem((tab, item.Key == "ForbiddWeaponsInAllEra"), item, editor);
            else
            {
                AddItem((tab, false), item, editor);
                if (bothCoalitions) AddItem((tab, true), item, editor);
            }
            editor.Visible = false;
        }

        void AddItem((EquipmentTab Tab, bool Secondary) key, DesignerItem item, Control editor)
        {
            if (!view.Groups.TryGetValue(key, out var group))
                view.Groups[key] = group = [];
            group.Add((item, editor));
        }
    }

    private static IReadOnlyList<DesignerItem> VisibleEquipmentItems(EquipmentTabView view) =>
        view.ActiveGroup.Where(item => item.Item.Key != CapsTableKey || view.InventoryEnabled).Select(item => item.Item).ToList();

    private void RefreshEquipmentCapsVisibility()
    {
        if (_categoryPanelCache.GetValueOrDefault(WarehouseWeaponCategory) is TableLayoutPanel panel &&
            panel.Controls[EquipmentTabsName] is EquipmentTabView view)
        {
            var enabled = EquipmentInventoryEnabled();
            if (view.InventoryEnabled == enabled) return;
            view.InventoryEnabled = enabled;
            if (_equipmentTab == EquipmentTab.Caps && view.Editors.TryGetValue(CapsTableKey, out var caps))
            {
                UpdateEquipmentLayout(view, () =>
                {
                    caps.Visible = enabled;
                    view.UpdateCapsCount();
                });
            }
        }
    }

    private void UpdateEquipmentLayout(EquipmentTabView view, Action update, bool resetScroll = false)
    {
        var displayed = ReferenceEquals(view.Parent?.Parent, _formHost);
        EditorSection.RunLayoutPass(() =>
        {
            view.SuspendLayout();
            view.Card.SuspendLayout();
            try
            {
                update();
            }
            finally
            {
                view.Card.ResumeLayout(false);
                view.ResumeLayout(true);
            }
            // Visibility can change while the card is suspended, even when its outer bounds stay the same.
            view.Card.PerformLayout();
            if (_equipmentTab == EquipmentTab.Locations && view.Locations is { } locations)
            {
                // Lay out the nested Locations editor at its final size.
                locations.PerformLayout();
            }
            if (displayed && resetScroll && _formHost.AutoScrollPosition != Point.Empty)
            {
                _formHost.AutoScrollPosition = Point.Empty;
                WeatherScrollHost.SynchronizeParent(_formHost);
            }
        });
    }

    private void ShowEquipmentView(EquipmentTabView view)
    {
        if ((_equipmentTab == EquipmentTab.Locations && !view.AllowLocations) ||
            (_equipmentTab == EquipmentTab.Caps && !view.HasInventoryCaps))
            _equipmentTab = EquipmentTab.Aircraft;
        view.UpdateNavigation(_equipmentTab, _equipmentRed, _equipmentAllEras);

        var secondary = _equipmentTab switch
        {
            EquipmentTab.Aircraft => view.SplitAircraft && _equipmentRed,
            EquipmentTab.Restrictions => view.HasEraRestrictions && view.HasAllErasRestrictions && _equipmentAllEras,
            _ => false
        };
        var group = view.Groups.GetValueOrDefault((_equipmentTab, secondary));
        foreach (var (item, editor) in view.ActiveGroup)
            if (group?.Contains((item, editor)) != true) editor.Visible = false;
        view.ActiveGroup = group ?? (IReadOnlyList<(DesignerItem, Control)>)[];
        foreach (var (item, editor) in view.ActiveGroup)
            editor.Visible = item.Key != CapsTableKey || view.InventoryEnabled;
        if (view.Locations is { } locations)
            locations.Visible = _equipmentTab == EquipmentTab.Locations && view.AllowLocations;
    }

    private void RefreshEquipmentLocationsAvailability()
    {
        if (_categoryPanelCache.GetValueOrDefault(WarehouseWeaponCategory) is not TableLayoutPanel panel ||
            panel.Controls[EquipmentTabsName] is not EquipmentTabView view || view.Locations is null) return;
        view.UpdateLocationsAvailability(IsEquipmentOptionTrue("PvP"));
        ShowEquipmentView(view);
    }

    private sealed class EquipmentTabView : TableLayoutPanel
    {
        private readonly PreviewButton[] _tabs;
        private readonly FlowLayoutPanel _coalitions;
        private readonly FlowLayoutPanel _restrictions;
        private readonly PreviewButton _blue;
        private readonly PreviewButton _red;
        private readonly PreviewButton _era;
        private readonly PreviewButton _allEras;
        private readonly Label _capsHeading;
        private readonly Label _capsCount;
        private readonly Label _aircraftHeading;
        private readonly TableLayoutPanel _restrictionHeading;
        private readonly Label _restrictionTitle;
        private readonly Label _restrictionCount;
        private readonly Dictionary<bool, (Label Title, Label Count, Button? Help)> _restrictionSources = new();
        private Label? _currentRestrictionCount;
        private Label? _capsCountSource;

        internal WarehouseCard Card { get; }
        internal IReadOnlyDictionary<string, Control> Editors { get; set; } = new Dictionary<string, Control>();
        internal Dictionary<(EquipmentTab, bool), List<(DesignerItem Item, Control Editor)>> Groups { get; } = new();
        internal IReadOnlyList<(DesignerItem Item, Control Editor)> ActiveGroup { get; set; } = [];
        internal Control? Locations { get; set; }
        internal DesignerItem? CachedCapsItem { get; set; }
        internal bool AllowLocations { get; set; }
        internal bool LocationsArePveOnly { get; set; }
        internal string AircraftContext { get; set; } = "";
        internal string EraRestrictionLabel { get; set; } = "";
        internal bool SplitAircraft { get; set; }
        internal bool HasEraRestrictions { get; set; }
        internal bool HasAllErasRestrictions { get; set; }
        internal bool InventoryEnabled { get; set; }
        internal bool HasInventoryCaps => Groups.ContainsKey((EquipmentTab.Caps, false));

        internal void UpdateLocationsAvailability(bool pvp)
        {
            AllowLocations = Locations is not null && !pvp;
            LocationsArePveOnly = Locations is not null && pvp;
        }

        internal EquipmentTabView(MainForm owner, int spacing, Font navigationFont, Font headingFont,
            Action<EquipmentTabView, EquipmentTab, bool?, bool?> open)
        {
            Name = EquipmentTabsName;
            AutoSize = true;
            AutoSizeMode = AutoSizeMode.GrowAndShrink;
            Dock = DockStyle.Top;
            Margin = Padding.Empty;
            ColumnCount = 1;
            RowCount = 2;
            ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
            SetStyle(ControlStyles.OptimizedDoubleBuffer, true);

            var tabs = MakeRow(ManagerLocalization.Translate("Aircraft and weapons tabs"));
            tabs.Padding = new Padding(0, 0, 0, 1);
            tabs.Paint += (_, e) =>
            {
                using var pen = new Pen(SystemInformation.HighContrast ? SystemColors.ControlText : BorderColor);
                e.Graphics.DrawLine(pen, 0, tabs.Height - 1, tabs.Width, tabs.Height - 1);
            };
            tabs.Margin = new Padding(0, 0, 0, spacing);
            _tabs =
            [
                MakeButton(tabs, ManagerLocalization.Translate("Aircraft"), "EquipmentTabAircraft", () => open(this, EquipmentTab.Aircraft, null, null)),
                MakeButton(tabs, ManagerLocalization.Translate("Inventory caps"), "EquipmentTabCaps", () => open(this, EquipmentTab.Caps, null, null)),
                MakeButton(tabs, ManagerLocalization.Translate("Restrictions"), "EquipmentTabRestrictions", () => open(this, EquipmentTab.Restrictions, null, null)),
                MakeButton(tabs, ManagerLocalization.Translate("Locations"), "EquipmentTabLocations", () => open(this, EquipmentTab.Locations, null, null))
            ];
            Controls.Add(tabs, 0, 0);

            Card = new WarehouseCard(5, shaded: true) { Padding = new Padding(spacing) };
            Card.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
            Controls.Add(Card, 0, 1);
            var headerSpacing = new Padding(spacing, 0, spacing, spacing / 2);
            var capsHeader = new TableLayoutPanel
            {
                Dock = DockStyle.Top, AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink,
                ColumnCount = 3, Margin = headerSpacing
            };
            capsHeader.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
            capsHeader.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
            capsHeader.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
            _capsHeading = new Label { AutoSize = true, Text = ManagerLocalization.Translate("Warehouse Weapon Caps"), Font = headingFont, Margin = Padding.Empty };
            _capsCount = new Label { AutoSize = true, Anchor = AnchorStyles.Right, Margin = Padding.Empty, Padding = new Padding(6, 2, 6, 2) };
            _capsCount.Paint += (_, e) =>
            {
                if (_capsCount.Width < 2 || _capsCount.Height < 2) return;
                var palette = SystemInformation.HighContrast;
                using var shape = ConfigSearchSurface.RoundedRectangle(_capsCount.ClientRectangle, 5);
                using var fill = new SolidBrush(palette ? SystemColors.Highlight : PreviewButton.EquipmentBlueFill);
                e.Graphics.FillPath(fill, shape);
                TextRenderer.DrawText(e.Graphics, _capsCount.Text, _capsCount.Font, _capsCount.ClientRectangle,
                    palette ? SystemColors.HighlightText : PreviewButton.EquipmentBlue,
                    TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPadding);
            };
            _aircraftHeading = new Label
            {
                Name = "EquipmentAircraftContext", AutoSize = true, Font = headingFont, Dock = DockStyle.Top, Margin = headerSpacing
            };
            capsHeader.Controls.Add(_capsHeading, 0, 0);
            capsHeader.Controls.Add(_capsCount, 2, 0);
            Card.Controls.Add(capsHeader, 0, 0);
            Card.Controls.Add(_aircraftHeading, 0, 0);
            _coalitions = MakeRow(ManagerLocalization.Translate("Coalition"));
            _blue = MakeButton(_coalitions, ManagerLocalization.Translate("Blue"), "EquipmentCoalitionBlue", () => open(this, EquipmentTab.Aircraft, false, null));
            _red = MakeButton(_coalitions, ManagerLocalization.Translate("Red"), "EquipmentCoalitionRed", () => open(this, EquipmentTab.Aircraft, true, null));
            Card.Controls.Add(_coalitions, 0, 2);
            _restrictionHeading = new TableLayoutPanel
            {
                Name = "EquipmentRestrictionHeading", Dock = DockStyle.Top,
                AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink,
                ColumnCount = 3, Margin = new Padding(0, spacing / 2, 0, spacing)
            };
            _restrictionHeading.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
            _restrictionHeading.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
            _restrictionHeading.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
            _restrictionTitle = new Label { AutoSize = true, Font = headingFont, Anchor = AnchorStyles.Left, Margin = Padding.Empty };
            _restrictionCount = new Label
            {
                Name = "EquipmentRestrictionCount", AutoSize = true, Font = new Font(Font, FontStyle.Bold),
                Anchor = AnchorStyles.Right, Margin = Padding.Empty, Padding = new Padding(8, 4, 8, 4)
            };
            var countFont = _restrictionCount.Font;
            _restrictionCount.Disposed += (_, _) => countFont.Dispose();
            _restrictionCount.Paint += (_, e) =>
            {
                if (_restrictionCount.Width < 2 || _restrictionCount.Height < 2) return;
                using var shape = ConfigSearchSurface.RoundedRectangle(_restrictionCount.ClientRectangle, 5);
                var highContrast = SystemInformation.HighContrast;
                using var fill = new SolidBrush(highContrast ? SystemColors.Highlight :
                    IsDarkPalette() ? Color.FromArgb(0x3B, 0x30, 0x20) : Color.FromArgb(0xF5, 0xEB, 0xD6));
                e.Graphics.FillPath(fill, shape);
                TextRenderer.DrawText(e.Graphics, _restrictionCount.Text, _restrictionCount.Font, _restrictionCount.ClientRectangle,
                    highContrast ? SystemColors.HighlightText : IsDarkPalette() ? Color.FromArgb(0xF7, 0xCB, 0x7A) : Color.FromArgb(0x79, 0x54, 0x17),
                    TextFormatFlags.HorizontalCenter | TextFormatFlags.VerticalCenter | TextFormatFlags.NoPadding);
            };
            _restrictionHeading.Controls.Add(_restrictionTitle, 0, 0);
            _restrictionHeading.Controls.Add(_restrictionCount, 2, 0);
            Card.Controls.Add(_restrictionHeading, 0, 0);
            _restrictions = MakeRow(ManagerLocalization.Translate("Restriction lists"));
            _era = MakeButton(_restrictions, ManagerLocalization.Translate("Current era"), "EquipmentRestrictionEra", () => open(this, EquipmentTab.Restrictions, null, false));
            _allEras = MakeButton(_restrictions, ManagerLocalization.Translate("All eras"), "EquipmentRestrictionAllEras", () => open(this, EquipmentTab.Restrictions, null, true));
            _restrictions.Margin = new Padding(0, 0, 0, spacing);
            Card.Controls.Add(_restrictions, 0, 3);

            FlowLayoutPanel MakeRow(string label) => new()
            {
                AccessibleName = label, Dock = DockStyle.Top, AutoSize = true, WrapContents = true,
                Margin = new Padding(0, 0, 0, spacing / 2)
            };
            PreviewButton MakeButton(FlowLayoutPanel row, string label, string name, Action click)
            {
                if (name.StartsWith("EquipmentTab", StringComparison.Ordinal))
                {
                    var tab = owner.MakeAiFlightNavigationButton(label, name, topTab: true, click);
                    tab.AiFlightPalette = false;
                    row.Controls.Add(tab);
                    return tab;
                }

                var button = new PreviewButton
                {
                    Name = name, Text = label, AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink,
                    Font = navigationFont,
                    Padding = new Padding(spacing, spacing / 2, spacing, spacing / 2),
                    Margin = new Padding(0, 0, spacing / 2, 0), MinimumSize = new Size(0, 2 * spacing),
                    RedSelectionAccent = name == "EquipmentCoalitionRed",
                    EquipmentNavigation = true, EquipmentTopTab = name.StartsWith("EquipmentTab", StringComparison.Ordinal)
                };
                StyleButton(button);
                button.Click += (_, _) => click();
                row.Controls.Add(button);
                return button;
            }
        }

        internal void UpdateNavigation(EquipmentTab tab, bool red, bool allEras)
        {
            for (var index = 0; index < _tabs.Length; index++)
                SetSelected(_tabs[index], index == (int)tab);
            _tabs[(int)EquipmentTab.Caps].Visible = HasInventoryCaps;
            _tabs[(int)EquipmentTab.Locations].Enabled = AllowLocations;
            _tabs[(int)EquipmentTab.Locations].Text = LocationsArePveOnly
                ? ManagerLocalization.Translate("Locations (PvE)") : ManagerLocalization.Translate("Locations");
            _capsHeading.Parent!.Visible = tab == EquipmentTab.Caps;
            if (tab == EquipmentTab.Caps) UpdateCapsCount();
            _aircraftHeading.Visible = tab == EquipmentTab.Aircraft;
            _aircraftHeading.Text = SplitAircraft
                ? ManagerLocalization.Translate("{0} · {1}", AircraftContext, red ? ManagerLocalization.Translate("Red") : ManagerLocalization.Translate("Blue"))
                : AircraftContext;
            _coalitions.Visible = tab == EquipmentTab.Aircraft && SplitAircraft;
            _restrictions.Visible = tab == EquipmentTab.Restrictions && HasEraRestrictions && HasAllErasRestrictions;
            ShowRestrictionHeading(tab, allEras);
            _era.Text = EraRestrictionLabel;
            SetSelected(_blue, !red);
            SetSelected(_red, red);
            SetSelected(_era, !allEras);
            SetSelected(_allEras, allEras);

            static void SetSelected(PreviewButton button, bool selected)
            {
                button.SelectionEmphasis = selected;
                if (!button.EquipmentTopTab) button.AccessibleDescription = selected ? ManagerLocalization.Translate("Selected") : null;
            }
        }

        internal void BindRestrictions(Dictionary<string, OptionsMarkerTarget>? targets, IEnumerable<string> keys)
        {
            _restrictionSources.Clear();
            if (targets is null) return;
            foreach (var key in keys)
            {
                var target = targets[key];
                var count = target.Editor.Controls.Find("EquipmentActiveCount:" + key, true).OfType<Label>().FirstOrDefault();
                if (count is null) continue;
                var help = _restrictionHeading.Controls["EquipmentRestrictionHelp:" + key] as Button;
                if (help is null && target.Header.Controls.OfType<Button>().FirstOrDefault(button => button.Text == "?") is { } button)
                {
                    help = button;
                    help.Name = "EquipmentRestrictionHelp:" + key;
                    help.Anchor = AnchorStyles.Left;
                    _restrictionHeading.Controls.Add(help, 1, 0);
                    target.Editor.Disposed += (_, _) => button.Dispose();
                }
                target.Title.Visible = false;
                _restrictionSources[key == "ForbiddWeaponsInAllEra"] = (target.Title, count, help);
            }
        }

        private void ShowRestrictionHeading(EquipmentTab tab, bool allEras)
        {
            var show = tab == EquipmentTab.Restrictions && _restrictionSources.Count > 0;
            _restrictionHeading.Visible = show;
            if (!show) return;
            var key = allEras && HasAllErasRestrictions || !HasEraRestrictions;
            if (!_restrictionSources.TryGetValue(key, out var selected)) return;
            if (_currentRestrictionCount != selected.Count)
            {
                if (_currentRestrictionCount is not null) _currentRestrictionCount.TextChanged -= RestrictionCountChanged;
                _currentRestrictionCount = selected.Count;
                _currentRestrictionCount.TextChanged += RestrictionCountChanged;
            }
            _restrictionTitle.Text = selected.Title.Text;
            foreach (var source in _restrictionSources.Values)
                if (source.Help is { } help) help.Visible = help == selected.Help;
            RestrictionCountChanged(null, EventArgs.Empty);
        }

        private void RestrictionCountChanged(object? sender, EventArgs args) =>
            _restrictionCount.Text = ManagerLocalization.Translate("{0} restricted", _currentRestrictionCount!.Text);

        internal void BindCapsCount(Control? editor, Label? title)
        {
            if (title is not null)
            {
                _capsHeading.Text = title.Text;
                title.Visible = false;
                if (title.Parent is FlowLayoutPanel header &&
                    header.Controls.OfType<Button>().FirstOrDefault(button => button.Text == "?") is { } help)
                {
                    var heading = (TableLayoutPanel)_capsHeading.Parent!;
                    heading.Controls.Add(help, 1, 0);
                    help.Anchor = AnchorStyles.Left;
                    editor!.Disposed += (_, _) => help.Dispose();
                }
            }
            if (_capsCountSource is not null) _capsCountSource.TextChanged -= CapsCountChanged;
            _capsCountSource = editor?.Controls.Find("EquipmentActiveCount:" + CapsTableKey, true).OfType<Label>().FirstOrDefault();
            if (_capsCountSource is not null) _capsCountSource.TextChanged += CapsCountChanged;
            UpdateCapsCount();
        }

        private void CapsCountChanged(object? sender, EventArgs args) => UpdateCapsCount();

        internal void UpdateCapsCount()
        {
            _capsCount.Visible = InventoryEnabled && _capsCountSource is not null;
            _capsCount.Text = _capsCountSource is null ? "" : ManagerLocalization.Translate("{0} capped", _capsCountSource.Text);
        }
    }
}
