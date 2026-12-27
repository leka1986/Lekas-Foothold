using System.Drawing;
using System.Windows.Forms;

namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    private const string DifficultyAdvancedCategory = "Difficulty advanced";
    private const string DifficultyAdvancedViewName = "DifficultyAdvancedView";
    private string? _difficultyAdvancedKey;
    private bool _difficultyAdvancedBlue;

    private static readonly (string Role, string[] Keys)[] DifficultyAdvancedRoles =
    [
        ("CAP", ["CapLimitStages", "BlueCapSupportStages"]),
        ("CAS", ["RedCasLimitStages", "BlueCasSupportStages"]),
        ("SEAD", ["RedSeadLimitStages", "BlueSeadSupportStages"]),
        ("Runway strike", ["RedRunwayStrikeLimitStages"]),
        ("Ignored aircraft", ConfigDocument.IgnoredAircraftKeys)
    ];

    private static bool IsDifficultyAdvancedTab(DesignerItem item) =>
        (item.StageTable is not null || item.IsGroup) && IsDifficultyAdvancedGrid(item.Key);

    private static bool IsDifficultyAdvancedGrid(string key) =>
        DifficultyAdvancedRoles.Any(role => Array.IndexOf(role.Keys, key) >= 0);

    private DifficultyAdvancedView? GetDifficultyAdvancedView(TableLayoutPanel panel, IReadOnlyList<DesignerItem> items)
    {
        var view = panel.Controls[DifficultyAdvancedViewName] as DifficultyAdvancedView;
        if (view is null && items.Any(IsDifficultyAdvancedTab))
        {
            view = new DifficultyAdvancedView(this);
            panel.Controls.Add(view, 0, 1);
        }
        return view;
    }

    private void RevealDifficultyAdvancedTab(Control target)
    {
        if (ContainingEditorSection(target) is { Parent.Parent: DifficultyAdvancedView view } section)
            view.Open(section.Key);
    }

    private static string IgnoredAircraftRole(int index) => index == 0 ? "CAP" : index == 1 ? "Red CAS" : "Blue CAS";

    private void AddIgnoredAircraft(ConfigEntry template, List<ConfigEntry> entries, DataGridView grid, string[] selected)
    {
        if (_document is null || grid.ReadOnly) return;
        var key = template.ParentKey;
        foreach (var id in selected)
        {
            var entry = TryAddTableEntry(key, id, "true", entries.FirstOrDefault() ?? template);
            if (entry is null) break;
            CompleteTableEntryAddition(entry, entries, linkedStructure: false, added =>
            {
                if (grid.IsDisposed) RefreshVisibleTableRows([entry]);
                else
                {
                    RefreshTableGrid(grid, entries);
                    if (added is not null) SelectGridRowByTag(grid, added);
                }
            });
        }
    }

    private Action CreateIgnoredAircraftPicker(ConfigEntry template, List<ConfigEntry> entries, SmoothDataGridView grid, TableLayoutPanel group)
    {
        var binding = (TableEditorBinding)group.Tag!;
        var key = binding.Key;
        var listed = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        var selected = new Dictionary<string, PreviewButton>(StringComparer.OrdinalIgnoreCase);
        var choices = new Dictionary<string, (string Label, string Search)>(StringComparer.OrdinalIgnoreCase);
        void AddChoice(string id)
        {
            if (choices.ContainsKey(id)) return;
            var terms = AircraftSearchTerms(id).ToArray();
            var label = terms.Length > 1 && !id.Contains(terms[1], StringComparison.OrdinalIgnoreCase)
                ? id + "    " + terms[1] : id;
            choices.Add(id, (label, string.Join("|", terms.Select(NormalizeEquipmentSearch))));
        }
        var role = IgnoredAircraftRole(Array.IndexOf(ConfigDocument.IgnoredAircraftKeys, key));
        var picker = new WarehouseCard(Zoomed(6))
        {
            Name = "IgnoredAircraftPicker:" + key, Visible = false, Padding = new Padding(Zoomed(12)),
            Margin = Padding.Empty, ColumnCount = 2, RowCount = 5
        };
        picker.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        picker.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
        picker.RowStyles.Add(new RowStyle(SizeType.AutoSize));
        picker.RowStyles.Add(new RowStyle(SizeType.AutoSize));
        picker.RowStyles.Add(new RowStyle(SizeType.AutoSize));
        picker.RowStyles.Add(new RowStyle(SizeType.Absolute, Zoomed(278)));
        picker.RowStyles.Add(new RowStyle(SizeType.AutoSize));
        var title = new Label
        {
            Text = ManagerLocalization.Translate("Add aircraft to {0}", ManagerLocalization.Translate(role)),
            Font = GetConfigSectionFont(), AutoSize = true, Margin = new Padding(0, 0, 0, Zoomed(9))
        };
        picker.Controls.Add(title, 0, 0);
        var count = new Label { Anchor = AnchorStyles.Right, AutoSize = true, Margin = title.Margin };
        picker.Controls.Add(count, 1, 0);
        var search = new ConfigSearchSurface.CueTextBox
        {
            AccessibleName = ManagerLocalization.Translate("Search aircraft"),
            CueText = ManagerLocalization.Translate("Search by aircraft name or DCS ID")
        };
        var customButton = MakeWarehouseActionButton(ManagerLocalization.Translate("+ Custom ID"), equipmentAction: true);
        var custom = new ConfigSearchSurface.CueTextBox
        {
            AccessibleName = ManagerLocalization.Translate("Custom DCS aircraft ID"),
            CueText = ManagerLocalization.Translate("Exact DCS aircraft ID")
        };
        var select = MakeWarehouseActionButton(ManagerLocalization.Translate("Select"), equipmentAction: true);
        ConfigSearchSurface InputRow(TextBox input, Button button, int row)
        {
            var frame = new ConfigSearchSurface(input, isSearch: row == 1)
            {
                Dock = DockStyle.Fill, Height = button.PreferredSize.Height,
                Margin = new Padding(0, 0, Zoomed(8), Zoomed(8))
            };
            ApplyConfigInputMetrics(frame);
            button.Dock = DockStyle.Fill;
            button.Margin = new Padding(0, 0, 0, Zoomed(8));
            picker.Controls.Add(frame, 0, row);
            picker.Controls.Add(button, 1, row);
            return frame;
        }
        InputRow(search, customButton, 1);
        var customFrame = InputRow(custom, select, 2);
        select.Visible = customFrame.Visible = false;
        var list = MakeEquipmentChoiceGrid("IgnoredAircraftChoices:" + key,
            ManagerLocalization.Translate("Available aircraft"), virtualMode: true);
        var selectedColumn = (DataGridViewCheckBoxColumn)list.Columns[0];
        selectedColumn.FlatStyle = FlatStyle.Standard;
        list.Dock = DockStyle.Fill;
        picker.Controls.Add(list, 0, 3);
        picker.SetColumnSpan(list, 2);
        var footer = new TableLayoutPanel
        {
            Dock = DockStyle.Top, ColumnCount = 2, RowCount = 1, Margin = new Padding(0, Zoomed(10), 0, 0)
        };
        footer.RowStyles.Add(new RowStyle(SizeType.Percent, 100));
        footer.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        footer.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
        var chosen = new FlowLayoutPanel
        {
            Name = "SelectedAircraft:" + key, Dock = DockStyle.Fill, Margin = Padding.Empty, WrapContents = true
        };
        var actions = new FlowLayoutPanel
        {
            AutoSize = true, Anchor = AnchorStyles.Right, WrapContents = false, Margin = Padding.Empty
        };
        var cancel = MakeWarehouseActionButton(ManagerLocalization.Translate("Cancel"), equipmentAction: true);
        var accept = MakeWarehouseActionButton(ManagerLocalization.Translate("Add selected"), equipmentAction: true);
        actions.Controls.Add(cancel);
        actions.Controls.Add(accept);
        footer.Controls.Add(chosen, 0, 0);
        footer.Controls.Add(actions, 1, 0);
        // Measure the last wrapped row after the action buttons and the parent have settled.
        var resizePending = false;
        chosen.Layout += (_, _) =>
        {
            if (resizePending || !chosen.IsHandleCreated || !chosen.Visible) return;
            resizePending = true;
            chosen.BeginInvoke((Action)(() =>
            {
                resizePending = false;
                if (!chosen.Visible || chosen.IsDisposed) return;
                var height = actions.PreferredSize.Height;
                if (chosen.Controls.Count > 0)
                {
                    var last = chosen.Controls[^1];
                    height = Math.Max(height, last.Bottom + last.Margin.Bottom);
                }
                if (footer.Height != height) footer.Height = height;
            }));
        };
        picker.Controls.Add(footer, 0, 4);
        picker.SetColumnSpan(footer, 2);
        binding.AircraftPicker = picker;
        group.Controls.Add(picker, 0, 3);
        ApplyThemeToControl(picker, restyleButtons: false, configOwner: this);

        var visible = new List<string>();
        var ordered = new List<string>();
        var catalog = new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        var availableCount = 0;
        list.CellValueNeeded += (_, e) =>
        {
            var id = visible[e.RowIndex];
            e.Value = e.ColumnIndex == 0 ? selected.ContainsKey(id) : choices[id].Label;
        };
        void RefreshSelection()
        {
            var id = custom.Text.Trim();
            var duplicate = listed.Contains(id) || selected.ContainsKey(id);
            count.Text = duplicate ? ManagerLocalization.Translate("Already selected")
                : visible.Count == 0 ? ManagerLocalization.Translate("No matches") : $"{visible.Count} / {availableCount}";
            accept.Enabled = selected.Count != 0;
            accept.Text = ManagerLocalization.Translate("Add selected") + (selected.Count == 0 ? "" : $" ({selected.Count})");
            select.Enabled = id.Length != 0 && !id.Any(char.IsControl) && !duplicate;
        }
        // Only change the button for the ID that was toggled. Filtering never rebuilds the selection.
        void Deselect(string id)
        {
            if (selected.Remove(id, out var button)) button.Dispose();
        }
        void SelectAircraft(string id)
        {
            var chip = MakeWarehouseActionButton(id + " ×", () =>
            {
                Deselect(id);
                var row = visible.IndexOf(id);
                if (row >= 0) list.InvalidateRow(row);
                RefreshSelection();
                search.Focus();
            });
            chip.UseMnemonic = false;
            chip.Font = GetConfigValueFont(.6f);
            chip.Padding = new Padding(Zoomed(4), 0, Zoomed(4), 0);
            chip.KeyDown += OnPickerKey;
            selected.Add(id, chip);
            chosen.Controls.Add(chip);
        }
        void Filter()
        {
            var query = NormalizeEquipmentSearch(search.Text);
            list.ClearCellHover();
            list.CurrentCell = null;
            visible.Clear();
            availableCount = 0;
            foreach (var id in ordered)
            {
                if (listed.Contains(id)) continue;
                availableCount++;
                if (choices[id].Search.Contains(query, StringComparison.Ordinal)) visible.Add(id);
            }
            if (list.RowCount != visible.Count) list.RowCount = visible.Count;
            if (visible.Count > 0 && list.FirstDisplayedScrollingRowIndex > 0) list.FirstDisplayedScrollingRowIndex = 0;
            list.Invalidate();
            RefreshSelection();
        }
        search.TextChanged += (_, _) => { if (picker.Visible) Filter(); };
        WireEquipmentChoiceToggle(list, row =>
        {
            if ((uint)row >= (uint)visible.Count) return;
            var id = visible[row];
            if (selected.ContainsKey(id)) Deselect(id);
            else SelectAircraft(id);
            list.InvalidateRow(row);
            RefreshSelection();
        });
        customButton.Click += (_, _) =>
        {
            select.Visible = customFrame.Visible = !customFrame.Visible;
            custom.Clear();
            (customFrame.Visible ? custom : search).Focus();
        };
        custom.TextChanged += (_, _) => RefreshSelection();
        custom.KeyDown += (_, e) =>
        {
            if (e.KeyCode != Keys.Enter) return;
            e.SuppressKeyPress = true;
            if (select.Enabled) select.PerformClick();
        };
        select.Click += (_, _) =>
        {
            var id = custom.Text.Trim();
            var known = ordered.Find(value => string.Equals(value, id, StringComparison.OrdinalIgnoreCase));
            if (known is null)
            {
                AddChoice(id);
                ordered.Insert(0, id);
            }
            SelectAircraft(known ?? id);
            custom.Clear();
            if (search.Text.Length == 0) Filter();
            else search.Clear();
            list.CurrentCell = list[1, visible.IndexOf(known ?? id)];
            custom.Focus();
        };
        void ClosePicker()
        {
            picker.Visible = false;
            grid.FlushPendingCompactHeightLayout();
            binding.AddButton.Focus();
        }
        cancel.Click += (_, _) => ClosePicker();
        accept.Click += (_, _) =>
        {
            var ids = ordered.Where(selected.ContainsKey).ToArray();
            ClosePicker();
            AddIgnoredAircraft(template, entries, grid, ids);
        };
        void OnPickerKey(object? sender, KeyEventArgs e)
        {
            if (e.KeyCode == Keys.Escape) ClosePicker();
            else if (e.KeyCode == Keys.Enter && sender == search) accept.PerformClick();
            else return;
            e.SuppressKeyPress = true;
        }
        foreach (var control in new Control[] { search, custom, customButton, select, list, cancel, accept })
            control.KeyDown += OnPickerKey;

        // Row edits and Undo change exclusions, not the catalog or the current search.
        void RefreshExclusions()
        {
            listed.Clear();
            foreach (var entry in entries)
            {
                listed.Add(entry.Key);
                Deselect(entry.Key);
            }
            Filter();
        }
        // Once the parent is hidden, WinForms already reports its children as invisible.
        // Collapse on re-entry, before the retained tab is measured and painted.
        group.VisibleChanged += (_, _) => { if (group.Visible) picker.Visible = false; };
        grid.ReadOnlyChanged += (_, _) => { if (grid.ReadOnly) picker.Visible = false; };
        grid.RowsRemoved += (_, _) => { if (picker.Visible) RefreshExclusions(); };
        grid.RowsAdded += (_, _) => { if (picker.Visible) RefreshExclusions(); };
        return () =>
        {
            if (picker.Visible) { ClosePicker(); return; }
            // Ending the previous virtual cell can still request its custom label.
            list.CurrentCell = null;
            // The other aircraft tables can change while this tab is hidden.
            catalog.Clear();
            foreach (var table in _document!.StringListTables.Where(table => IsAircraftList(table.Key)))
                foreach (var item in table.Items.Concat(table.CommentedItems))
                    catalog.Add(item.Value);
            if (catalog.Count != ordered.Count || !catalog.SetEquals(ordered))
            {
                foreach (var id in ordered)
                    if (!catalog.Contains(id)) choices.Remove(id);
                ordered.Clear();
                ordered.AddRange(catalog);
                ordered.Sort(StringComparer.OrdinalIgnoreCase);
                foreach (var id in ordered) AddChoice(id);
            }
            chosen.SuspendLayout();
            try
            {
                foreach (var chip in selected.Values) chip.Dispose();
                selected.Clear();
            }
            finally { chosen.ResumeLayout(true); }
            select.Visible = customFrame.Visible = false;
            custom.Clear();
            search.Clear();
            RefreshExclusions();
            footer.Height = actions.PreferredSize.Height;
            picker.Visible = true;
            grid.FlushPendingCompactHeightLayout();
            search.Focus();
            _formHost.ScrollControlIntoView(picker);
        };
    }

    private sealed class DifficultyAdvancedView : Panel
    {
        private readonly MainForm _owner;
        private readonly FlowLayoutPanel _tabsRow;
        private readonly Panel _viewport = new() { Height = 0, Margin = Padding.Empty };
        private readonly List<(PreviewButton Button, string[] Keys)> _roles = [];
        private readonly Dictionary<string, EditorSection> _sections = new(StringComparer.Ordinal);
        private readonly Dictionary<string, SmoothDataGridView> _grids = new(StringComparer.Ordinal);
        private readonly Dictionary<string, (PreviewButton Tab, bool? Blue)> _navigation = new(StringComparer.Ordinal);
        private readonly Dictionary<string, FlowLayoutPanel> _choices = new(StringComparer.Ordinal);
        private EditorSection? _current;
        private PreviewButton? _activeTab;
        private int _measuredTabWidth = -1;
        private int _tabHeight;
        private bool _layingOut;

        internal DifficultyAdvancedView(MainForm owner)
        {
            _owner = owner;
            Name = DifficultyAdvancedViewName;
            Dock = DockStyle.Top;
            Margin = Padding.Empty;
            SetStyle(ControlStyles.OptimizedDoubleBuffer, true);
            _tabsRow = new FlowLayoutPanel { Name = "DifficultyAdvancedRoles", AccessibleName = ManagerLocalization.Translate("Difficulty role"),
                Margin = new Padding(0, 0, 0, owner.Zoomed(12)),
                Padding = new Padding(0, 0, 0, 1) };
            _tabsRow.Paint += (_, args) =>
            {
                using var line = new Pen(BorderColor);
                args.Graphics.DrawLine(line, 0, _tabsRow.Height - 1, _tabsRow.Width, _tabsRow.Height - 1);
            };
            foreach (var (role, keys) in DifficultyAdvancedRoles)
            {
                var button = owner.MakeAiFlightNavigationButton(role, "DifficultyRole:" + role, topTab: true, () =>
                {
                    var preferred = role == "Ignored aircraft" ? "CapCountIgnoreTypes" :
                        keys[Math.Min(owner._difficultyAdvancedBlue ? 1 : 0, keys.Length - 1)];
                    Open(_sections.ContainsKey(preferred) ? preferred : keys.FirstOrDefault(_sections.ContainsKey));
                });
                _roles.Add((button, keys));
                for (var index = 0; index < keys.Length; index++)
                    _navigation.Add(keys[index], (button, keys.Length == 2 ? index == 1 : null));
                _tabsRow.Controls.Add(button);
            }
            Controls.Add(_tabsRow);
            Controls.Add(_viewport);
            ClientSizeChanged += (_, _) => LayoutContent();
            VisibleChanged += (_, _) => LayoutContent();
        }

        internal IEnumerable<EditorSection> Sections => _sections.Values;

        internal void UpdateRoleNotices(List<OptionNotice>? notices)
        {
            foreach (var (button, keys) in _roles)
            {
                button.OptionsChangedIndicator = notices?.Any(notice => Array.IndexOf(keys, notice.Block.Key) >= 0) == true;
            }
        }

        internal void Bind(IReadOnlyList<EditorSection> sections)
        {
            SuspendLayout();
            _viewport.SuspendLayout();
            try
            {
                _sections.Clear();
                _grids.Clear();
                foreach (var key in _choices.Keys.Where(key => _choices[key].IsDisposed).ToArray())
                    _choices.Remove(key);
                foreach (var section in sections)
                {
                    _sections.Add(section.Key, section);
                    _grids.Add(section.Key, section.Body.Controls[0].Tag is TableEditorBinding { Grid: SmoothDataGridView table }
                        ? table : EnumerateChildControls<SmoothDataGridView>(section.Body).Single());
                    if (ReferenceEquals(section.Parent, _viewport)) continue;
                    section.Margin = Padding.Empty;
                    section.Visible = false;
                    _viewport.Controls.Add(section);
                    BindChoices(section);
                }
                foreach (var (button, keys) in _roles)
                    button.Visible = keys.Any(_sections.ContainsKey);
                _measuredTabWidth = -1;
                foreach (var panel in _choices.Values)
                {
                    var available = 0;
                    foreach (PreviewButton button in panel.Controls)
                    {
                        var hasSection = _sections.ContainsKey((string)button.Tag!);
                        button.Visible = hasSection;
                        if (hasSection) available++;
                    }
                    panel.Visible = available > 1;
                }

                Visible = _sections.Count > 0;
                MinimumSize = new Size(sections.Select(section => section.Body.MinimumSize.Width).DefaultIfEmpty(0).Max(), 0);
                if (_current is { IsDisposed: true }) _current = null;
                var keyToOpen = _owner._difficultyAdvancedKey;
                if (keyToOpen is null || !_sections.ContainsKey(keyToOpen))
                    keyToOpen = DifficultyAdvancedRoles.SelectMany(role => role.Keys).FirstOrDefault(_sections.ContainsKey);
                if (keyToOpen is not null) Open(keyToOpen);
                LayoutContent();
            }
            finally
            {
                _viewport.ResumeLayout(true);
                EditorSection.RunLayoutPass(() => ResumeLayout(true));
            }
        }

        private void BindChoices(EditorSection section)
        {
            var (role, keys) = DifficultyAdvancedRoles.First(role => Array.IndexOf(role.Keys, section.Key) >= 0);
            var panel = new FlowLayoutPanel { AccessibleName = role == "Ignored aircraft" ? ManagerLocalization.Translate("Aircraft count rule") : ManagerLocalization.Translate("Coalition"),
                AutoSize = true, WrapContents = false, Anchor = AnchorStyles.Right, Margin = Padding.Empty };
            for (var index = 0; keys.Length > 1 && index < keys.Length; index++)
            {
                var key = keys[index];
                var label = role == "Ignored aircraft" ? IgnoredAircraftRole(index)
                    : index == 0 ? "Red" : "Blue";
                var button = _owner.MakeAiFlightNavigationButton(label, "DifficultyChoice:" + key, topTab: false, () => Open(key),
                    useEquipmentSizing: role != "Ignored aircraft");
                button.Tag = key;
                button.SelectionEmphasis = key == section.Key;
                button.AccessibleDescription = button.SelectionEmphasis ? ManagerLocalization.Translate("Selected") : null;
                panel.Controls.Add(button);
            }
            _choices.Add(section.Key, panel);
            section.UseTabbedDifficultyHeader(panel);
        }

        internal void Open(string? key)
        {
            if (key is null || !_sections.TryGetValue(key, out var section) || ReferenceEquals(_current, section)) return;
            var (tab, blue) = _navigation[key];
            if (!ReferenceEquals(_activeTab, tab))
            {
                if (_activeTab is not null)
                {
                    _activeTab.SelectionEmphasis = false;
                }
                _activeTab = tab;
                tab.SelectionEmphasis = true;
            }
            _owner._difficultyAdvancedKey = key;
            if (blue.HasValue) _owner._difficultyAdvancedBlue = blue.Value;
            var redrawHandle = _viewport.Visible && _viewport.IsHandleCreated ? _viewport.Handle : IntPtr.Zero;
            if (redrawHandle != IntPtr.Zero) SendZoomRedrawMessage(redrawHandle, 0x000B, IntPtr.Zero, IntPtr.Zero);
            try
            {
                EditorSection.RunLayoutPass(() =>
                {
                    SuspendLayout();
                    _viewport.SuspendLayout();
                    try
                    {
                        if (_current is { IsDisposed: false } previous)
                        {
                            previous.SizeChanged -= ResizeViewport;
                            SetSectionVisible(previous, visible: false);
                        }
                        _current = section;
                        section.Expanded = true;
                        if (section.Width != ClientSize.Width) section.Width = ClientSize.Width;
                        SetSectionVisible(section, visible: true);
                    }
                    finally
                    {
                        try { _viewport.ResumeLayout(true); }
                        finally { ResumeLayout(true); }
                    }
                });

                // Propagate grid and wrapped help heights with fresh measurements after the visibility pass.
                _grids[key].FlushPendingCompactHeightLayout();
                EditorSection.RunLayoutPass(() =>
                    section.Body.PerformLayout(section.Body.Controls[0], nameof(PreferredSize)));
                ResizeViewport(section, EventArgs.Empty);
                section.SizeChanged += ResizeViewport;
            }
            finally
            {
                if (redrawHandle != IntPtr.Zero && _viewport.IsHandleCreated && _viewport.Handle == redrawHandle)
                {
                    SendZoomRedrawMessage(redrawHandle, 0x000B, new IntPtr(1), IntPtr.Zero);
                    _viewport.Invalidate(true);
                }
            }
            Parent?.Invalidate();
        }

        private static void SetSectionVisible(EditorSection section, bool visible)
        {
            // Visibility propagates through the retained editor and requests layout at each level.
            // Hold those requests until the subtree is visible, then lay it out from the outside in.
            var header = section.EditorHeader!;
            var heading = header.Parent!;
            var body = section.Body;
            var editor = body.Controls[0];
            section.SuspendLayout();
            heading.SuspendLayout();
            header.SuspendLayout();
            body.SuspendLayout();
            editor.SuspendLayout();
            try { section.Visible = visible; }
            finally
            {
                editor.ResumeLayout(false);
                body.ResumeLayout(false);
                header.ResumeLayout(false);
                heading.ResumeLayout(false);
                section.ResumeLayout(false);
            }
            if (!visible) return;
            section.PerformLayout();
            heading.PerformLayout();
            header.PerformLayout();
            body.PerformLayout();
            editor.PerformLayout();
        }

        private void ResizeViewport(object? sender, EventArgs e)
        {
            if (ReferenceEquals(sender, _current)) LayoutContent();
        }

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
                _viewport.SetBounds(0, _tabHeight + _tabsRow.Margin.Bottom, width, _current.Height);
                Height = _viewport.Bottom;
            }
            finally { _layingOut = false; }
        }
    }
}
