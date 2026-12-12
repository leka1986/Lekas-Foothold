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
        ("Ignored aircraft", ["CapCountIgnoreTypes", "RedCasCountIgnoreTypes", "BlueCasCountIgnoreTypes"])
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
                    _grids.Add(section.Key, EnumerateChildControls<SmoothDataGridView>(section.Body).Single());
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
                var label = role == "Ignored aircraft" ? (index == 0 ? "CAP" : index == 1 ? "Red CAS" : "Blue CAS")
                    : index == 0 ? "Red" : "Blue";
                var button = _owner.MakeAiFlightNavigationButton(label, "DifficultyChoice:" + key, topTab: false, () => Open(key));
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
