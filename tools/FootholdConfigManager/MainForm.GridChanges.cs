using System.Drawing.Drawing2D;
using System.Globalization;

namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    private sealed record GridChangeMark(string OriginalHelp, string Help, string? Badge);

    internal sealed partial class SmoothDataGridView
    {
        private Dictionary<DataGridViewCell, GridChangeMark>? _gridChangeMarks;
        private Font? _gridBadgeFont;
        private int _gridBadgeWidth;
        private int _gridBadgeHeight;
        private string _gridAddedCaption = "";
        private string _gridRemovedCaption = "";
        private string _gridChangedCaption = "";
        private Size _gridChangedBadgeSize;
        private LinkLabel? _removedRowsLink;
        private string[] _removedGridRows = Array.Empty<string>();
        internal int? GridRemovalVersion { get; set; }

        internal void ConfigureGridChangeBadges(Font font) => _gridBadgeFont = font;

        private void MeasureGridChangeBadges(string badge)
        {
            if (_gridBadgeFont is not { } font) return;
            const TextFormatFlags flags = TextFormatFlags.NoPadding | TextFormatFlags.NoPrefix | TextFormatFlags.SingleLine;
            if (badge == "Changed")
            {
                if (_gridChangedBadgeSize.IsEmpty)
                {
                    _gridChangedCaption = ManagerLocalization.Translate("Changed");
                    _gridChangedBadgeSize = TextRenderer.MeasureText(_gridChangedCaption, font, Size.Empty, flags);
                }
                return;
            }
            if (_gridBadgeWidth != 0) return;
            _gridAddedCaption = ManagerLocalization.Translate("ADDED");
            _gridRemovedCaption = ManagerLocalization.Translate("REMOVED");
            var added = TextRenderer.MeasureText(_gridAddedCaption, font, Size.Empty, flags);
            var removed = TextRenderer.MeasureText(_gridRemovedCaption, font, Size.Empty, flags);
            _gridBadgeWidth = Math.Max(added.Width, removed.Width);
            _gridBadgeHeight = Math.Max(added.Height, removed.Height);
        }

        internal void BindRemovedGridRows(LinkLabel label) => _removedRowsLink = label;

        internal IReadOnlyList<string> RemovedGridRows => _removedGridRows;

        internal void SetRemovedGridRows(string[] names)
        {
            if (_gridChangeMarks is not null)
            {
                foreach (var cell in _gridChangeMarks.Keys.Where(cell => cell.DataGridView != this).ToArray())
                    _gridChangeMarks.Remove(cell);
            }
            if (_removedRowsLink is null || _removedGridRows.AsSpan().SequenceEqual(names)) return;
            _removedGridRows = names;
            _removedRowsLink.Text = ManagerLocalization.Lookup("Ui.Grid.RemovedRows", names.Length);
            _removedRowsLink.Visible = names.Length != 0;
        }

        internal void MarkPendingGridCell(DataGridViewCell cell, string? note, string? badge = null)
        {
            GridChangeMark? old = null;
            _gridChangeMarks?.TryGetValue(cell, out old);
            if (old is null && note is null) return;

            var original = old is not null && cell.ToolTipText == old.Help ? old.OriginalHelp : cell.ToolTipText;
            if (note is null)
            {
                _gridChangeMarks!.Remove(cell);
                cell.ToolTipText = original;
            }
            else
            {
                var help = original.Length == 0 ? note : note + Environment.NewLine + original;
                if (old is not null && old.Help == help && old.Badge == badge && cell.ToolTipText == help) return;
                if (badge is not null) MeasureGridChangeBadges(badge);
                _gridChangeMarks ??= new();
                _gridChangeMarks[cell] = new GridChangeMark(original, help, badge);
                cell.ToolTipText = help;
            }
            InvalidateCell(cell);
        }

        internal void ClearSavedGridChanges()
        {
            if (_gridChangeMarks is { Count: > 0 } marks)
            {
                foreach (var pair in marks)
                {
                    if (pair.Key.DataGridView != this) continue;
                    if (pair.Key.ToolTipText == pair.Value.Help) pair.Key.ToolTipText = pair.Value.OriginalHelp;
                    InvalidateCell(pair.Key);
                }
                marks.Clear();
            }
            SetRemovedGridRows(Array.Empty<string>());
        }

        private GridChangeMark? ReadGridChangeMark(int column, int row) =>
            _gridChangeMarks is { Count: > 0 } && row >= 0 && column >= 0
                ? _gridChangeMarks.GetValueOrDefault(this[column, row]) : null;

        private void PaintGridChange(DataGridViewCellPaintingEventArgs e, GridChangeMark mark)
        {
            var bounds = e.CellBounds;
            if (bounds.Width < 5 || bounds.Height < 5) return;
            var graphics = e.Graphics!;
            var state = graphics.Save();
            try
            {
                graphics.SetClip(e.ClipBounds, CombineMode.Intersect);
                var inset = Math.Max(1, (int)Math.Round(DeviceDpi / 96f));
                var namedChange = mark.Badge == "Changed";
                var badgeWidth = (namedChange ? _gridChangedBadgeSize.Width : _gridBadgeWidth) + inset * 8;
                if (mark.Badge is not null && _gridBadgeFont is not null && !e.Handled &&
                    bounds.Width >= badgeWidth + inset * 8 + (e.CellStyle!.Font ?? Font).Height)
                {
                    e.Paint(e.ClipBounds, e.PaintParts & ~DataGridViewPaintParts.ContentForeground);
                    var textHeight = namedChange ? _gridChangedBadgeSize.Height : _gridBadgeHeight;
                    var height = Math.Min(bounds.Height - inset * 4, textHeight + inset * 2);
                    var badge = new Rectangle(bounds.Right - badgeWidth - inset * 5,
                        bounds.Y + (bounds.Height - height) / 2, badgeWidth, height);
                    var textBounds = Rectangle.FromLTRB(bounds.Left + inset * 4, bounds.Top, badge.Left - inset * 5, bounds.Bottom);
                    var selected = (e.State & DataGridViewElementStates.Selected) != 0;
                    TextRenderer.DrawText(graphics, e.FormattedValue?.ToString() ?? "", e.CellStyle.Font ?? Font,
                        textBounds, selected ? e.CellStyle.SelectionForeColor : e.CellStyle.ForeColor,
                        TextFormatFlags.NoPrefix | TextFormatFlags.VerticalCenter | TextFormatFlags.SingleLine |
                        TextFormatFlags.EndEllipsis | TextFormatFlags.NoPadding);
                    PaintEquipmentChangeBadge(graphics, mark.Badge, _gridBadgeFont, badge, inset * 3,
                        namedChange ? _gridChangedCaption : mark.Badge == "ADDED" ? _gridAddedCaption : _gridRemovedCaption);
                }
                else if (namedChange)
                {
                    if (!e.Handled) e.Paint(e.ClipBounds, e.PaintParts);
                }
                else
                {
                    if (!e.Handled) e.Paint(e.ClipBounds, e.PaintParts);
                    var color = SystemInformation.HighContrast ? SystemColors.HotTrack :
                        mark.Badge == "ADDED" ? IsDarkPalette() ? Color.FromArgb(160, 230, 191) : Color.FromArgb(11, 87, 56) :
                        IsDarkPalette() ? Color.FromArgb(224, 167, 86) : Color.FromArgb(152, 96, 20);
                    using var pen = new Pen(color, inset);
                    var outline = Rectangle.Inflate(bounds, -inset, -inset);
                    graphics.DrawRectangle(pen, outline.X, outline.Y, outline.Width - 1, outline.Height - 1);
                    using var accent = new SolidBrush(color);
                    graphics.FillRectangle(accent, outline.Left, outline.Top, inset * 2, outline.Height);
                }
                e.Handled = true;
            }
            finally
            {
                graphics.Restore(state);
            }
        }
    }

    private void ConfigurePendingGrid(SmoothDataGridView grid, FlowLayoutPanel actions)
    {
        grid.ConfigureGridChangeBadges(GetConfigValueFont(-1f, FontStyle.Bold));
        var removed = new LinkLabel
        {
            Name = "RemovedGridRows", Visible = false, AutoSize = true, Font = GetConfigValueFont(-1f, FontStyle.Bold),
            LinkColor = IsDarkPalette() ? Color.FromArgb(255, 207, 135) : Color.FromArgb(120, 67, 0),
            LinkBehavior = LinkBehavior.HoverUnderline, Margin = new Padding(Zoomed(3), Zoomed(7), 0, 0)
        };
        removed.LinkClicked += (_, _) =>
        {
            var menu = new ContextMenuStrip { ShowImageMargin = false };
            foreach (var name in grid.RemovedGridRows) menu.Items.Add(new ToolStripLabel(name));
            menu.Closed += (_, _) => menu.Dispose();
            StyleToolbarMenu(menu);
            menu.Show(removed, new Point(0, removed.Height));
        };
        actions.Controls.Add(removed);
        grid.BindRemovedGridRows(removed);
    }

    private static void MarkGridValue(SmoothDataGridView grid, DataGridViewCell cell, string? saved, string current,
        ConfigTupleFieldKind kind = ConfigTupleFieldKind.Raw, string? badge = null)
    {
        if (saved is null || StringComparer.Ordinal.Equals(saved, current))
        {
            grid.MarkPendingGridCell(cell, null);
            return;
        }
        if (kind == ConfigTupleFieldKind.Number &&
            decimal.TryParse(saved, NumberStyles.Float, CultureInfo.InvariantCulture, out var before) &&
            decimal.TryParse(current, NumberStyles.Float, CultureInfo.InvariantCulture, out var after) && before == after)
            saved = current;
        if (kind == ConfigTupleFieldKind.Boolean)
        {
            saved = ManagerLocalization.Translate(saved.Equals("true", StringComparison.OrdinalIgnoreCase) ? "true" : "false");
            current = ManagerLocalization.Translate(current.Equals("true", StringComparison.OrdinalIgnoreCase) ? "true" : "false");
        }
        grid.MarkPendingGridCell(cell, !StringComparer.Ordinal.Equals(saved, current)
            ? ManagerLocalization.Lookup("Ui.Grid.ChangedValue", saved, current) : null, badge);
    }

    private static void MarkAddedGridRow(SmoothDataGridView grid, DataGridViewRow row, bool added) =>
        grid.MarkPendingGridCell(row.Cells[0], added ? ManagerLocalization.Translate("ADDED") : null, added ? "ADDED" : null);

    private string? SavedGridEntryValue(ConfigEntry entry) =>
        _document?.SavedGridEntries(entry.ParentKey)?.GetValueOrDefault(entry.GridOriginalKey ?? entry.Key);

    private void UpdateEntryGridChanges(DataGridViewRow row, ConfigEntry entry, IReadOnlyList<string>? currentTuple = null)
    {
        if (row.DataGridView is not SmoothDataGridView grid || _document is null) return;
        var saved = SavedGridEntryValue(entry);
        if (entry.ParentKey is RedSamTableKey or BlueSamTableKey && entry.Kind == ConfigValueKind.Boolean &&
            saved is not null && grid.Columns.Contains("value"))
        {
            grid.MarkPendingGridCell(row.Cells["value"], null);
            MarkGridValue(grid, row.Cells[0], saved, entry.ValueText, ConfigTupleFieldKind.Boolean, "Changed");
            return;
        }
        MarkAddedGridRow(grid, row, saved is null);
        if (grid.Columns.Contains("value"))
        {
            MarkGridValue(grid, row.Cells["value"], saved, entry.ValueText, entry.Kind switch
            {
                ConfigValueKind.Boolean => ConfigTupleFieldKind.Boolean,
                ConfigValueKind.Number => ConfigTupleFieldKind.Number,
                _ => ConfigTupleFieldKind.Raw
            });
        }
        else if (grid.Columns.Contains("price") && TryReadPriceRank(entry.ValueText, out var price, out var rank))
        {
            var oldPrice = "";
            var oldRank = "";
            var hadPrice = saved is not null && TryReadPriceRank(saved, out oldPrice, out oldRank);
            MarkGridValue(grid, row.Cells["price"], hadPrice ? oldPrice : null, price, ConfigTupleFieldKind.Number);
            MarkGridValue(grid, row.Cells["rank"], hadPrice ? oldRank : null, rank, ConfigTupleFieldKind.Number);
        }
        else if (grid.Columns.Contains("iff1") || grid.Columns.Contains("field0"))
        {
            var callsign = grid.Columns.Contains("iff1");
            if (callsign) MarkGridValue(grid, row.Cells["callsign"], saved is null ? null : entry.GridOriginalKey, entry.Key);
            var first = callsign ? 2 : 1;
            var count = callsign ? 4 : entry.TupleFields.Count;
            var changed = saved is not null && !StringComparer.Ordinal.Equals(saved, entry.ValueText);
            var old = changed ? entry.GetTupleValues(saved!) : null;
            var current = changed ? currentTuple ?? entry.GetTupleValues() : null;
            for (var i = 0; i < count; i++)
            {
                var field = callsign ? null : entry.TupleFields[i];
                var before = old?.ElementAtOrDefault(i) ?? (changed ? "" : null);
                var after = current?.ElementAtOrDefault(i) ?? "";
                if (field?.Kind == ConfigTupleFieldKind.Choice && before is not null)
                {
                    before = field.Choices.FirstOrDefault(choice => choice.Literal == before)?.Display ?? before;
                    after = field.Choices.FirstOrDefault(choice => choice.Literal == after)?.Display ?? after;
                }
                MarkGridValue(grid, row.Cells[first + i], before, after, field?.Kind ?? ConfigTupleFieldKind.Raw);
            }
        }
    }

    private void UpdateRemovedEntryGridRows(SmoothDataGridView grid, string key, List<ConfigEntry> current)
    {
        var saved = _document?.SavedGridEntries(key);
        if (saved is null || saved.Count == 0) { grid.SetRemovedGridRows(Array.Empty<string>()); return; }
        var keys = current.Select(entry => entry.GridOriginalKey ?? entry.Key).ToHashSet(StringComparer.Ordinal);
        grid.SetRemovedGridRows(saved.Keys.Where(key => !keys.Contains(key)).Select(key => ManagerLocalization.Translate(key)).ToArray());
    }

    private void UpdatePendingTableRemovals(TableEditorBinding binding)
    {
        var grid = (SmoothDataGridView)binding.Grid;
        if (grid.GridRemovalVersion == _linkedStructureVersion) return;
        grid.GridRemovalVersion = _linkedStructureVersion;
        UpdateRemovedEntryGridRows(grid, binding.Key, FindChildren(binding.Key));
    }

    private void UpdateStringListGridChange(DataGridViewRow row, string tableKey, string value, bool active)
    {
        var grid = (SmoothDataGridView)row.DataGridView!;
        var saved = _document?.WasStringListValueActive(tableKey, value);
        var badge = saved is not null && saved != active ? active ? "ADDED" : "REMOVED" : null;
        grid.MarkPendingGridCell(row.Cells["value"], badge is null ? null : ManagerLocalization.Translate(badge), badge);
    }

    private void UpdateRemovedStringListRows(SmoothDataGridView grid, ConfigStringListTable table, IEnumerable<string> visible)
    {
        var saved = _document?.SavedStringListValues(table.Key);
        if (saved is null || saved.Count == 0) { grid.SetRemovedGridRows(Array.Empty<string>()); return; }
        var present = visible.ToHashSet(StringComparer.Ordinal);
        grid.SetRemovedGridRows(saved.Where(value => !present.Contains(value)).ToArray());
    }

    private void UpdateStageGridChanges(DataGridViewRow row, ConfigStageTable table, ConfigStageRow source)
    {
        var grid = (SmoothDataGridView)row.DataGridView!;
        var saved = _document?.SavedStageRows(table)?.Contains(source) == true;
        MarkAddedGridRow(grid, row, !saved);
        MarkGridValue(grid, row.Cells["player"], saved ? ConfigStageRow.FormatDecimal(source.OriginalPlayer) : null,
            ConfigStageRow.FormatDecimal(source.Player), ConfigTupleFieldKind.Number);
        MarkGridValue(grid, row.Cells["amount"], saved ? ConfigStageRow.FormatDecimal(source.OriginalAmount) : null,
            ConfigStageRow.FormatDecimal(source.Amount), ConfigTupleFieldKind.Number);
    }

    private void ClearSavedGridChanges()
    {
        foreach (var root in _categoryPanelCache.Values.Where(panel => !ReferenceEquals(panel.Parent, _formHost))
                     .Append(_formHost).Distinct())
        {
            foreach (var grid in EnumerateChildControls<SmoothDataGridView>(root)) grid.ClearSavedGridChanges();
        }
    }
}
