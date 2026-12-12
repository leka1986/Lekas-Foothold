using System.Drawing;
using System.Windows.Forms;

namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    private const string StartupFundsKey = "StartupFunds";

    // The normal render and condition reconciliation share editor construction.
    private void AddCategoryItemEditor(TableLayoutPanel panel, string categoryName, DesignerItem item)
    {
        if (item.StringListTable is not null)
        {
            panel.Controls.Add(RegisterOptionsTarget(panel, BuildStringListEditor(item.StringListTable, categoryName), item.Key));
            return;
        }

        if (item.StageTable is not null)
        {
            panel.Controls.Add(RegisterOptionsTarget(panel, BuildStageTableEditor(item.StageTable,
                categoryName == DifficultyAdvancedCategory && IsDifficultyAdvancedTab(item)), item.Key));
            return;
        }

        if (item.IsGroup)
        {
            if (item.Key == StartupFundsKey && item.Linked is null)
            {
                panel.Controls.Add(RegisterOptionsTarget(panel, BuildStartupFundsEditor(item), item.Key));
                return;
            }

            if (categoryName == AiFlightsCategory && item.Linked is null && IsAiFlightTemplate(item.Key) &&
                item.Entries.Count > 0 && item.Entries.All(entry => entry.Kind == ConfigValueKind.Boolean && entry.TupleFields.Count == 0))
            {
                panel.Controls.Add(RegisterOptionsTarget(panel, new AiFlightEditor(this, item), item.Key));
                return;
            }

            var editor = MarkConfigSearchTarget(item.Key.Equals("CallsignOverrides", StringComparison.Ordinal)
                ? BuildCallsignOverridesEditor(item.Key, item.Entries)
                : BuildLinkedOrStandardTableEditor(item.Key, item.Entries, item.Linked), item.Key);
            if (categoryName.Equals("Mission Rules", StringComparison.OrdinalIgnoreCase))
                PrepareTemplateEditor(editor, item);
            panel.Controls.Add(RegisterOptionsTarget(panel, editor, item.Key));
            if (item.Linked is not null)
            {
                void KeepLinkedTableReachable()
                {
                    var width = editor.MinimumSize.Width + editor.Margin.Horizontal + panel.Padding.Horizontal +
                        (ContainingEditorSection(editor)?.Body.Padding.Horizontal ?? 0);
                    if (panel.MinimumSize.Width < width) panel.MinimumSize = new Size(width, panel.MinimumSize.Height);
                    if (ReferenceEquals(panel.Parent, _formHost)) _formHost.AutoScrollMinSize = new Size(panel.MinimumSize.Width, 0);
                }
                editor.SizeChanged += (_, _) => KeepLinkedTableReachable();
                KeepLinkedTableReachable();
            }
            return;
        }

        var entry = item.Entries.FirstOrDefault();
        if (entry is not null)
        {
            panel.Controls.Add(RegisterOptionsTarget(panel, BuildEntryEditor(entry), item.Key, entry));
        }
    }

    private Control BuildStartupFundsEditor(DesignerItem item)
    {
        var group = new EditorLayoutPanel
        {
            Dock = DockStyle.Top, AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink,
            ColumnCount = 1, RowCount = 2
        };
        group.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        group.RowStyles.Add(new RowStyle(SizeType.AutoSize));
        group.RowStyles.Add(new RowStyle(SizeType.AutoSize));
        var header = new FlowLayoutPanel { AutoSize = true, Dock = DockStyle.Top, Padding = GetTableHeaderPadding() };
        var title = GetConfiguredGroupLabel(item.Key);
        header.Controls.Add(new Label { Text = _localization.ConfigText(item.Key, "Label", title), AutoSize = true, Margin = GetTableHeaderLabelMargin() });
        if (_activeImportedNewEntryKeys.Contains(item.Key)) header.Controls.Add(MakeNewBadgeLabel());
        var help = _document?.Metadata.Entries.GetValueOrDefault(item.Key)?.Help;
        if (string.IsNullOrWhiteSpace(help))
            help = item.Entries.FirstOrDefault(entry => !string.IsNullOrWhiteSpace(entry.ParentDescription))?.ParentDescription;
        if (!string.IsNullOrWhiteSpace(help)) header.Controls.Add(MakeHelpButton(title, help, item.Key));
        group.Controls.Add(header, 0, 0);
        ConfigureTableHeaderSizing(group, header);

        var fields = new TableLayoutPanel
        {
            Dock = DockStyle.Top, AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink,
            ColumnCount = 2, RowCount = 2,
            Margin = new Padding(3, 0, 0, 0)
        };
        fields.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        // The section body supplies the right inset. Match the scalar row's input column after its leading margin.
        fields.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, SettingsInputColumnWidth - SettingsInputLeadingInset));
        fields.CellPaint += (_, args) =>
        {
            if (args.Row != 0 || args.Column != 0) return;
            using var divider = new Pen(BorderColor);
            var y = args.CellBounds.Bottom - 1;
            args.Graphics.DrawLine(divider, 0, y, fields.ClientSize.Width - 1, y);
        };
        group.Controls.Add(fields, 0, 1);
        var rowInset = Zoomed(17);
        var rowMargin = new Padding(0, rowInset, 0, rowInset);
        AddField(0, "1", ManagerLocalization.Lookup("Ui.Common.Red"));
        AddField(1, "2", ManagerLocalization.Lookup("Ui.Common.Blue"));
        return group;

        void AddField(int row, string key, string label)
        {
            fields.RowStyles.Add(new RowStyle(SizeType.AutoSize));
            fields.Controls.Add(new Label
            {
                Text = label, AutoSize = true, Anchor = AnchorStyles.Left,
                Font = ConfigSettingLabelFont, Margin = rowMargin
            }, 0, row);
            var entry = item.Entries.FirstOrDefault(candidate => candidate.Key == key && IsTableRowVisible(candidate));
            if (entry is not { Kind: ConfigValueKind.Number } ||
                !decimal.TryParse(entry.ValueText, System.Globalization.NumberStyles.Float, System.Globalization.CultureInfo.InvariantCulture, out _))
            {
                fields.Controls.Add(new Label { Text = entry?.ValueText ?? "—", AutoSize = true,
                    Anchor = AnchorStyles.Left, Margin = rowMargin }, 1, row);
                return;
            }

            var field = (TableLayoutPanel)BuildNumberControl(entry, useFullRange: true);
            // The section help already explains that these amounts are credits.
            var input = ConfigureStandaloneNumericInput(field);
            field.Dock = DockStyle.None;
            field.Anchor = AnchorStyles.Left | AnchorStyles.Right;
            field.Margin = rowMargin;
            field.Enabled = !ShouldLockTableEditor(item.Key, out _) && !ShouldLockEntryEditor(entry, out _);
            input.AccessibleName = label;
            fields.Controls.Add(MarkConfigSearchTarget(field, entry.DisplayKey), 1, row);
        }
    }

    private bool TryRefreshConditionCategory(string categoryName, IReadOnlySet<string> targetKeys)
    {
        if (!_categoryPanelCache.TryGetValue(categoryName, out var cached)) return true;
        // Global/theme/designer invalidations retain their original rebuild contract.
        if (_dirtyCategoryPanels.Contains(categoryName) || cached is not TableLayoutPanel panel ||
            categoryName.Equals("Difficulty Stages", StringComparison.OrdinalIgnoreCase)) return false;
        var items = GetDesignerItems(categoryName, includeTableRows: false);
        var targets = panel.Tag as Dictionary<string, OptionsMarkerTarget>;
        var equipment = panel.Controls[EquipmentTabsName] as EquipmentTabView;
        if (targets is null && panel.Controls.Count != 1 && equipment is null) return false;
        if (items.Any(item => item.IsGroup && (item.Key != StartupFundsKey || item.Linked is not null) && item.StageTable is null &&
            targets?.TryGetValue(item.Key, out var target) == true && target.Editor is not AiFlightEditor &&
            target.Editor.Tag is not TableEditorBinding)) return false;

        var enabledCaps = equipment is null || EquipmentInventoryEnabled();
        var retainedCaps = equipment?.CachedCapsItem is not null && targets?.ContainsKey(CapsTableKey) == true;
        if (retainedCaps && targetKeys.Count == 1 && targetKeys.Contains(CapsTableKey))
        {
            RefreshNewCategoryVisibility(categoryName, items);
            RefreshEquipmentCapsVisibility();
            ApplyOptionsMarkers(new[] { categoryName });
            return true;
        }

        var activeKeys = _activeImportedNewEntryKeys.ToArray();
        var activeCategory = _activeImportedNewCategoryName;
        var wasLoading = _loadingForm;
        var isDisplayed = ReferenceEquals(panel.Parent, _formHost);
        var scroll = _formHost.AutoScrollPosition;
        var membershipChanged = false;
        RefreshNewCategoryVisibility(categoryName, items);
        _activeImportedNewEntryKeys.Clear();
        if (string.Equals(activeCategory, categoryName, StringComparison.OrdinalIgnoreCase)) _activeImportedNewEntryKeys.UnionWith(activeKeys);
        if (_newCategoryVisibility.TryGetValue(categoryName, out var visible)) _activeImportedNewEntryKeys.UnionWith(visible.EntryKeys);
        _activeImportedNewCategoryName = HasUnseenImportedNewEntries(categoryName) ? categoryName : null;
        _loadingForm = true;
        panel.SuspendLayout();
        try
        {
            var keys = items.Select(item => item.Key).ToHashSet(StringComparer.Ordinal);
            if (retainedCaps && !enabledCaps) keys.Add(CapsTableKey);
            if (targets is not null)
                foreach (var key in targets.Keys.Where(key => !keys.Contains(key)).ToArray())
                {
                    membershipChanged = true;
                    var obsolete = targets[key].Editor;
                    targets.Remove(key);
                    obsolete.Parent!.Controls.Remove(obsolete);
                    ControlTreeDisposer.Dispose(obsolete, _toolTip);
                }

            for (var index = 0; index < items.Count; index++)
            {
                var item = items[index];
                if (targets?.TryGetValue(item.Key, out var target) != true)
                {
                    membershipChanged = true;
                    AddCategoryItemEditor(panel, categoryName, item);
                    targets = (Dictionary<string, OptionsMarkerTarget>)panel.Tag!;
                    target = targets[item.Key];
                    ApplyThemeToControl(target.Editor, restyleButtons: false, configOwner: this);
                    WireBackgroundDehighlightHandlers(target.Editor);
                    if (!isDisplayed && item.Key == "RevealSamOnMfdAfterDetection" && target.Editor is EditorLayoutPanel reveal)
                        reveal.NeedsLayoutOnAttach = true;
                }
                else if (target!.Editor is AiFlightEditor flights)
                {
                    flights.Reconcile(item.Entries);
                }
                else if (item.Key == StartupFundsKey && item.Linked is null)
                {
                    var locked = ShouldLockTableEditor(StartupFundsKey, out _);
                    foreach (var entry in item.Entries.Where(entry => entry.Key is "1" or "2"))
                    {
                        var field = target.Editor.Controls.Find(ConfigSearchTargetNamePrefix + entry.DisplayKey, true).FirstOrDefault();
                        if (field is not null) field.Enabled = !locked && !ShouldLockEntryEditor(entry, out _);
                    }
                }
                else if (target.Editor.Tag is TableEditorBinding table &&
                    (table.Entries is null || !table.Entries.SequenceEqual(item.Entries) ||
                     targetKeys.Contains(item.Key) || item.Linked?.SourceKeys.Overlaps(targetKeys) == true))
                {
                    table.Linked = item.Linked;
                    // Add/Remove actions capture this owned view list when the editor is built.
                    var entries = table.Entries!;
                    if (!entries.SequenceEqual(item.Entries))
                    {
                        entries.Clear();
                        entries.AddRange(item.Entries);
                    }
                    // Refresh choices/lock facts first; row sync reuses those final model facts.
                    ApplyTableEditorLockState(table);
                    RefreshTableGrid(table.Grid, entries);
                }
            }
            if (membershipChanged || equipment is not null)
            {
                ArrangeEditorSections(panel, categoryName, items, applyPalette: true);
            }
            if (HasUnseenImportedNewEntries(categoryName)) _preparedUnviewedCategories.Add(categoryName);
            ApplyOptionsMarkers(new[] { categoryName });
        }
        catch
        {
            // A partially reconciled view must never be advertised as reusable.
            MarkCategoryPanelDirty(categoryName);
            return false;
        }
        finally
        {
            _loadingForm = wasLoading;
            _activeImportedNewEntryKeys.Clear();
            _activeImportedNewEntryKeys.UnionWith(activeKeys);
            _activeImportedNewCategoryName = activeCategory;
            panel.ResumeLayout(performLayout: isDisplayed);
            if (isDisplayed)
            {
                _formHost.AutoScrollPosition = new Point(-scroll.X, -scroll.Y);
                WeatherScrollHost.SynchronizeParent(_formHost);
            }
        }
        return true;
    }
}
