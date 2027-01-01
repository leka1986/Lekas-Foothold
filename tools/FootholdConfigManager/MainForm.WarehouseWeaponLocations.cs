namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    private const string WarehouseWeaponCategory = "Aircraft / Weapons";
    private const string WarehouseWeaponEditorName = "WarehouseWeaponLocations";
    private const int EquipmentDefaultRows = 12;
    private const int AircraftWeaponsDefaultRows = 20;
    private const int EquipmentPaneHalfGap = 32;
    private event Action<ConfigDocument, string, Dictionary<string, string[]>?>? WarehouseRulesRestored;
    private event Action? WarehouseRestrictionEraChanged;
    private static readonly (Func<string> Label, string? Prefix)[] WarehouseWeaponTypes =
    [
        (() => ManagerLocalization.Translate("All types"), null),
        (() => ManagerLocalization.Translate("Bombs"), "weapons.bombs."),
        (() => ManagerLocalization.Translate("Containers"), "weapons.containers."),
        (() => ManagerLocalization.Translate("Missiles"), "weapons.missiles."),
        (() => ManagerLocalization.Translate("Fuel tanks"), "weapons.droptanks."),
        (() => ManagerLocalization.Translate("Rockets"), "weapons.nurs."),
        (() => ManagerLocalization.Translate("Adapters"), "weapons.adapters."),
        (() => ManagerLocalization.Translate("Gun mounts"), "weapons.gunmounts."),
        (() => ManagerLocalization.Translate("Shells"), "weapons.shells."),
        (() => ManagerLocalization.Translate("Torpedoes"), "weapons.torpedoes.")
    ];
    private sealed record EquipmentSearchEntry(string Label, string SearchId, string SearchNames = "",
        string Aircraft = "", Dictionary<string, string>? MountAircraft = null)
    {
        internal bool MatchesStore(string term) =>
            SearchNames.Contains(term, StringComparison.Ordinal) || SearchId.Contains(term, StringComparison.Ordinal);
    }
    private static readonly Lazy<ReleaseWeaponCatalog> BuiltInWarehouseWeapons = new(() => ReleaseWeaponCatalog.WithSearchData(null));

    private static EquipmentSearchEntry WeaponSearchEntry(string id, WeaponDetails? details,
        Dictionary<string, string[]>? mounts, HashSet<string> aircraftTerms)
    {
        static string IndexNames(IEnumerable<string> names) =>
            "|" + string.Join("|", names.Select(NormalizeEquipmentSearch).Distinct(StringComparer.Ordinal)) + "|";

        var label = details?.Label ?? WarehouseWeaponName(id);
        var terms = new[] { label }.Concat(details?.Aliases ?? []);
        var aircraft = (details?.Aircraft ?? []).SelectMany(WeaponAircraftTerms).Select(NormalizeEquipmentSearch)
            .Distinct(StringComparer.Ordinal).ToArray();
        aircraftTerms.UnionWith(aircraft);
        return new EquipmentSearchEntry(label, NormalizeEquipmentSearch(id), IndexNames(terms), "|" + string.Join("|", aircraft) + "|",
            mounts?.ToDictionary(pair => "weapons." + pair.Key + ".", pair => IndexNames(pair.Value.SelectMany(WeaponAircraftTerms))));
    }

    private sealed class WeaponPickerCatalog
    {
        internal ReleaseWeaponCatalog? Release { get; }
        internal HashSet<string> ModIds { get; }
        internal Dictionary<string, EquipmentSearchEntry> Entries { get; }
        internal HashSet<string> AircraftTerms { get; } = new(StringComparer.Ordinal);
        internal int MaxAircraftTerm { get; }
        internal Dictionary<string, HashSet<string>> RocketPods { get; } = new(StringComparer.Ordinal);
        internal Lazy<string[]> Ids { get; }
        internal Lazy<EquipmentSearch<StringListBucketItem>> Index { get; }

        internal WeaponPickerCatalog(ReleaseWeaponCatalog? release)
        {
            Release = release;
            ModIds = ModWeaponIds.Value;
            if (release?.ModWeapons is { } groups)
            {
                // The release owns its stock list. Keep the offline labels for older, local-only stores.
                ModIds = new(ModIds, StringComparer.Ordinal);
                ModIds.ExceptWith(release.WeaponIds);
                foreach (var (family, names) in groups)
                    foreach (var name in names) ModIds.Add($"weapons.{family}.{name}");
            }
            var local = BuiltInWarehouseWeapons.Value;
            Entries = new(StringComparer.Ordinal);
            foreach (var id in local.WeaponIds.Concat(release?.WeaponIds ?? []).Concat(release?.Metadata?.Keys.AsEnumerable() ?? [])
                .Concat(release?.Supplemental?.Keys.AsEnumerable() ?? [])
                .Distinct(StringComparer.Ordinal))
            {
                var published = release?.Metadata?.GetValueOrDefault(id) ?? release?.Supplemental?.GetValueOrDefault(id);
                var embedded = local.Metadata!.GetValueOrDefault(id);
                // Older caches predate the expanded loadout names and aircraft links.
                var useEmbedded = published is null || release?.Supplemental is null && embedded is not null;
                var details = useEmbedded ? embedded : published;
                var mounts = (useEmbedded ? local : release)?.Mounts?.GetValueOrDefault(id);
                var entry = WeaponSearchEntry(id, details, mounts, AircraftTerms);
                Entries.Add(id, entry);
                if (mounts?.GetValueOrDefault("nurs") is { } carriers)
                {
                    // Pods can share ammunition. A match for one pod must not imply the other fits.
                    var end = entry.Label.IndexOf(" pod", StringComparison.OrdinalIgnoreCase);
                    if (end <= 0) continue;
                    var pod = NormalizeEquipmentSearch(entry.Label[..end]);
                    if (!RocketPods.TryGetValue(pod, out var names)) RocketPods.Add(pod, names = new(StringComparer.Ordinal));
                    names.UnionWith(carriers.SelectMany(WeaponAircraftTerms).Select(NormalizeEquipmentSearch));
                }
            }
            MaxAircraftTerm = AircraftTerms.Select(term => term.Length).DefaultIfEmpty().Max();
            Ids = new(() => Entries.Keys.OrderBy(id => Entries[id].Label, StringComparer.OrdinalIgnoreCase)
                .ThenBy(id => id, StringComparer.Ordinal).ToArray());
            Index = new(() => new EquipmentSearch<StringListBucketItem>(Ids.Value.Select(id =>
                new StringListBucketItem(id, null, IsActive: false, CatalogOnly: true, IsNew: false)),
                item => item.Value, weapons: true));
        }
    }

    // Fallback for offline use, older releases and stores outside the release's stock list.
    private static readonly Lazy<HashSet<string>> ModWeaponIds = new(() =>
    {
        using var stream = typeof(MainForm).Assembly.GetManifestResourceStream("FootholdConfigManager.WarehouseWeaponMods")
            ?? throw new InvalidOperationException("Missing mod weapon list.");
        using var reader = new StreamReader(stream);
        var ids = new HashSet<string>(StringComparer.Ordinal);
        while (reader.ReadLine() is { } id) ids.Add(id);
        return ids;
    });

    private static Lazy<WeaponPickerCatalog> WarehouseWeaponCatalog = new(() => new(ReadStoredWarehouseCatalog()));
    private ReleaseWeaponCatalog? _presentedWeaponCatalog;
    private event Action? WarehouseWeaponCatalogChanged;

    private static ReleaseWeaponCatalog? ReadStoredWarehouseCatalog()
    {
        try
        {
            var cache = new FileInfo(Path.Combine(RuntimeSettings.SettingsDirectory, ReleaseWeaponCatalog.CacheName));
            if (cache.Exists && cache.Length <= ReleaseWeaponCatalog.MaximumBytes)
                return ReleaseWeaponCatalog.Parse(File.ReadAllBytes(cache.FullName));
        }
        catch (Exception exception) when (exception is IOException or InvalidDataException or UnauthorizedAccessException or System.Text.Json.JsonException)
        {
            System.Diagnostics.Trace.TraceWarning("Could not read the cached Foothold weapon catalog: " + exception.Message);
        }
        return null;
    }

    private void RefreshWarehouseWeaponCatalog(ReleaseWeaponCatalog release)
    {
        if (ReferenceEquals(_presentedWeaponCatalog, release)) return;
        _presentedWeaponCatalog = release;
        if (WarehouseWeaponCatalog.IsValueCreated && WarehouseWeaponCatalog.Value.Release is { } loaded &&
            loaded.Metadata is null && release.Metadata is null && loaded.Supplemental is null && release.Supplemental is null &&
            loaded.ModWeapons is null && release.ModWeapons is null &&
            loaded.WeaponIds.SequenceEqual(release.WeaponIds, StringComparer.Ordinal)) return;

        WarehouseWeaponCatalog = new(() => new(release));
        WarehouseWeaponCatalogChanged?.Invoke();
    }

    private static IEnumerable<string> EquipmentWeaponIds(IEnumerable<string> additionalIds) =>
        WarehouseWeaponCatalog.Value.Ids.Value.Concat(additionalIds).Distinct(StringComparer.Ordinal);

    private sealed record SavedWarehouseRule(string WeaponId, Label Title, Label Badge, LinkLabel Review);

    private Control? BuildWarehouseWeaponLocationsEditor()
    {
        using var probe = WarehouseLayoutProbe.Enter("build warehouse picker");
        var document = _document;
        if (document is null) return null;

        WarehouseWeaponLocations? settings;
        try
        {
            if (!document.TryReadWarehouseWeaponLocations(out settings) || settings is null ||
                settings.Catalog.Count == 0) return null;
        }
        catch (InvalidDataException ex)
        {
            return new Label { AutoSize = true, Text = ManagerLocalization.Translate("Warehouse Weapon Locations: {0}", ex.Message) };
        }

        var restrictionTables = document.StringListTables.Where(table => IsWarehouseRestrictionList(table.Key))
            .ToDictionary(table => table.Key, StringComparer.Ordinal);
        var restrictions = new Dictionary<string, (string Key, string Badge, string Reason)>(StringComparer.Ordinal);
        string? eraRestrictionKey = null;

        var root = new WarehouseCard(Zoomed(5)) { Name = WarehouseWeaponEditorName };
        root.Padding = new Padding(Zoomed(16));
        root.Margin = new Padding(0, 0, 0, Zoomed(15));
        root.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        var body = Column();
        body.Name = "WarehouseWeaponLocationsBody";
        var heading = new TableLayoutPanel
        {
            AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink, Dock = DockStyle.Top, ColumnCount = 3
        };
        heading.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
        heading.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        heading.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
        var intro = Column();
        var title = Title(ManagerLocalization.Translate("Warehouse Weapon Locations"));
        title.Font = GetConfigValueFont(5f, FontStyle.Bold);
        intro.Anchor = AnchorStyles.Left | AnchorStyles.Right;
        if (_activeImportedNewEntryKeys.Contains(WarehouseWeaponEditorName))
        {
            var titleRow = Row();
            titleRow.Controls.Add(title);
            titleRow.Controls.Add(MakeNewBadgeLabel());
            intro.Controls.Add(titleRow);
        }
        else intro.Controls.Add(title);
        intro.Controls.Add(new Label { AutoSize = true, Text = ManagerLocalization.Translate("Choose which warehouses can stock each weapon in PvE.") });
        heading.Controls.Add(intro, 1, 0);

        var missionField = Column();
        missionField.Controls.Add(new Label { AutoSize = true, Text = ManagerLocalization.Translate("Mission") });
        var mission = new WheelSafeComboBox
        {
            Name = "WarehouseLocationMission", Width = Zoomed(222),
            DropDownStyle = ComboBoxStyle.DropDownList, AccessibleName = ManagerLocalization.Translate("Mission")
        };
        var savedCounts = new Dictionary<string, int>(StringComparer.Ordinal);
        mission.FormattingEnabled = true;
        mission.Format += (_, args) =>
        {
            if (args.ListItem is not string name || !savedCounts.TryGetValue(name, out var count) || count == 0) return;
            args.Value = count == 1 ? ManagerLocalization.Translate("{0} (1 rule)", name)
                : ManagerLocalization.Translate("{0} ({1} rules)", name, count);
        };
        StyleConfigDropdown(mission);

        mission.Items.AddRange(settings.Catalog.Keys.Cast<object>().ToArray());
        missionField.Controls.Add(mission);
        heading.Controls.Add(missionField, 2, 0);
        heading.Margin = new Padding(0, 0, 0, Zoomed(12));
        var hasRules = settings.Rules.Values.Any(rules => rules.Values.Any(names => names.Length > 0));
        heading.Controls.Add(Disclosure(ManagerLocalization.Translate("Warehouse Weapon Locations"), "ToggleWarehouseWeaponLocations", body, expanded =>
        {
            missionField.Visible = expanded;
            heading.Margin = expanded ? new Padding(0, 0, 0, Zoomed(12)) : Padding.Empty;
            root.Invalidate();
        }, initiallyExpanded: hasRules), 0, 0);
        root.SectionHeading = heading;
        root.Controls.Add(heading);
        root.Controls.Add(body);

        var columns = new TableLayoutPanel
        {
            Dock = DockStyle.Top, AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink, ColumnCount = 2
        };
        columns.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 50));
        columns.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 50));
        columns.Margin = new Padding(0, 0, 0, Zoomed(8));
        var left = PickerCard(ManagerLocalization.Translate("Choose weapons"));
        var right = PickerCard(ManagerLocalization.Translate("Allowed warehouses"));
        left.Margin = new Padding(0, 0, Zoomed(EquipmentPaneHalfGap), 0);
        right.Margin = new Padding(Zoomed(EquipmentPaneHalfGap), 0, 0, 0);
        columns.Controls.Add(left, 0, 0);
        columns.Controls.Add(right, 1, 0);
        columns.SizeChanged += (_, _) =>
        {
            WarehouseLayoutProbe.Count(WarehouseLayoutProbe.Counter.PickerSize);
            var stacked = columns.ClientSize.Width < Zoomed(690);
            var span = stacked ? 2 : 1;
            if (columns.GetColumnSpan(left) == span) return;
            using var trace = WarehouseLayoutProbe.Enabled
                ? WarehouseLayoutProbe.Enter("change warehouse columns", $"width={columns.ClientSize.Width} stacked={stacked}") : null;
            columns.SuspendLayout();
            columns.SetCellPosition(right, new TableLayoutPanelCellPosition(stacked ? 0 : 1, stacked ? 1 : 0));
            columns.SetColumnSpan(left, span);
            columns.SetColumnSpan(right, span);
            left.Margin = stacked ? new Padding(0, 0, 0, Zoomed(8)) : new Padding(0, 0, Zoomed(EquipmentPaneHalfGap), 0);
            right.Margin = stacked ? Padding.Empty : new Padding(Zoomed(EquipmentPaneHalfGap), 0, 0, 0);
            columns.ResumeLayout(true);
        };
        body.Controls.Add(columns);

        var search = new ConfigSearchSurface.CueTextBox
        {
            Name = "WarehouseWeaponSearch", AccessibleName = ManagerLocalization.Translate("Search weapons"),
            CueText = ManagerLocalization.Translate("Search by weapon, aircraft, or DCS ID")
        };
        var selectedWeapons = new HashSet<string>(StringComparer.Ordinal);
        var weapons = MakeEquipmentChoiceGrid("WarehouseWeaponChoices", ManagerLocalization.Translate("Weapons"),
            virtualMode: true,
            dcsId: (grid, row) => grid.Tag is string[] ids && (uint)row < (uint)ids.Length ? ids[row] : null);
        weapons.Tag = Array.Empty<string>();
        weapons.CellValueNeeded += (_, e) =>
        {
            var ids = (string[])weapons.Tag!;
            if ((uint)e.RowIndex >= (uint)ids.Length) return;
            var id = ids[e.RowIndex];
            e.Value = e.ColumnIndex == 0 ? selectedWeapons.Contains(id) : WeaponLabel(id);
        };
        var locations = MakeEquipmentChoiceGrid("WarehouseLocationChoices", ManagerLocalization.Translate("Airbases"), virtualMode: true);
        var airbaseLabel = Subheading(ManagerLocalization.Translate("Airbases"));
        var carriers = MakeEquipmentChoiceGrid("WarehouseCarrierChoices", ManagerLocalization.Translate("Carriers"), virtualMode: true);
        var carrierLabel = Subheading(ManagerLocalization.Translate("Carriers"));
        carrierLabel.Margin = new Padding(0, Zoomed(16), 0, Zoomed(2));
        var selectedLocations = new HashSet<string>(StringComparer.Ordinal);
        var locationsByMission = new Dictionary<string, (string[] Airbases, string[] Ships)>(StringComparer.Ordinal);
        foreach (var name in settings.Catalog.Keys)
            locationsByMission.Add(name, BuildLocationRows(name));
        foreach (var list in new[] { locations, carriers })
        {
            list.Tag = Array.Empty<string>();
            list.CellValueNeeded += (_, e) =>
            {
                var names = (string[])list.Tag;
                if ((uint)e.RowIndex >= (uint)names.Length) return;
                var name = names[e.RowIndex];
                e.Value = e.ColumnIndex == 0 ? selectedLocations.Contains(name) : name;
            };
        }
        // The weapon picker is shared across missions. Only warehouse choices and rules depend on the map.
        var extraWeapons = settings.Rules.Values.SelectMany(rules => rules.Keys)
            .Where(id => !WarehouseWeaponCatalog.Value.Entries.ContainsKey(id)).ToHashSet(StringComparer.Ordinal);
        string[] matches = [];
        EquipmentSearch<string>? weaponIndex = null;
        var selectedOnly = false;

        var typeFilter = MakeEquipmentWeaponTypeFilter("WarehouseWeaponType");
        var searchRow = MakeEquipmentSearchRow(search, typeFilter);
        left.Controls.Add(searchRow);
        var (matchToolbar, updateMatchToolbar, wireMatchToolbar) = MakeWeaponSelectionToolbar("Locations", showMatchCount: true);
        left.Controls.Add(matchToolbar);
        left.Controls.Add(weapons);

        right.Controls.Add(airbaseLabel);
        right.Controls.Add(locations);
        right.Controls.Add(carrierLabel);
        right.Controls.Add(carriers);
        var pickerGrip = MakeEquipmentListResizeGrip(weapons, locations, columns, AircraftWeaponsDefaultRows,
            AirbaseHeightFor, minimumRows: 4);
        pickerGrip.Margin = new Padding(0, 0, 0, Zoomed(6));
        columns.Margin = Padding.Empty;
        body.Controls.Add(pickerGrip);

        var custom = Row();
        var customId = new ConfigSearchSurface.CueTextBox
        {
            Name = "WarehouseCustomWeaponId", AccessibleName = ManagerLocalization.Translate("Custom DCS weapon ID"),
            CueText = ManagerLocalization.Translate("Exact DCS weapon ID")
        };
        var customFrame = new ConfigSearchSurface(customId, isSearch: false)
        {
            Width = Zoomed(230), Height = Zoomed(34), Margin = new Padding(0, 0, Zoomed(5), 0)
        };
        ApplyConfigInputMetrics(customFrame);
        customFrame.ApplyPalette(InputBackground, ControlBorderColor, BrandColor, HelpTextColor, HeaderBackground);
        custom.Controls.Add(customFrame);
        var addCustom = ActionButton(ManagerLocalization.Translate("Add"));
        addCustom.MinimumSize = new Size(addCustom.MinimumSize.Width, customFrame.Height);
        MatchCustomInputHeight(customFrame, addCustom);
        custom.Controls.Add(addCustom);
        var showCustom = ActionButton(ManagerLocalization.Translate("+ Add custom weapon"), () =>
        {
            custom.Visible = !custom.Visible;
            if (custom.Visible) customId.Focus();
        });
        showCustom.Anchor = AnchorStyles.Left;
        showCustom.Margin = new Padding(0, Zoomed(6), 0, 0);
        left.Controls.Add(showCustom);
        left.Controls.Add(custom);
        custom.Visible = false;

        var summaryRow = new WarehouseCard(Zoomed(5), outlined: false)
        {
            ColumnCount = 2, Padding = new Padding(Zoomed(10)), Margin = new Padding(0, 0, 0, Zoomed(10))
        };
        summaryRow.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        summaryRow.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
        var summaryText = Column();
        var summary = Title("");
        var detail = new Label { AutoSize = true, Name = "WarehouseRuleSummaryDetail" };
        summaryText.SizeChanged += (_, _) => detail.MaximumSize = new Size(Math.Max(1, summaryText.Width - Zoomed(6)), 0);
        summary.Margin = Padding.Empty;
        detail.Font = GetConfigValueFont(.6f);
        detail.Margin = Padding.Empty;
        summaryText.Controls.Add(summary);
        summaryText.Controls.Add(detail);
        var selectionWarning = WarningLabel("");
        selectionWarning.Visible = false;
        selectionWarning.Margin = new Padding(0, Zoomed(4), 0, 0);
        summaryText.Controls.Add(selectionWarning);
        summaryText.SizeChanged += (_, _) => selectionWarning.MaximumSize = new Size(Math.Max(1, summaryText.Width - Zoomed(6)), 0);
        var selectionReview = RestrictionLink(ManagerLocalization.Translate("Review restriction"));
        selectionReview.Visible = false;
        summaryText.Controls.Add(selectionReview);
        summaryRow.Controls.Add(summaryText, 0, 0);
        var apply = RuleAction(ManagerLocalization.Translate("Apply rules"));
        apply.TextAccentOnly = true;
        apply.Name = "ApplyWarehouseWeaponRules";
        summaryRow.Controls.Add(apply, 1, 0);
        body.Controls.Add(summaryRow);
        var savedHeader = new TableLayoutPanel
        {
            Dock = DockStyle.Top, AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink,
            ColumnCount = 2, Margin = new Padding(0, Zoomed(3), 0, Zoomed(7))
        };
        savedHeader.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
        savedHeader.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        var savedRows = Column();
        savedRows.Name = "WarehouseSavedRuleRows";
        var noSavedRules = new Label { AutoSize = true, Text = ManagerLocalization.Translate("No custom rules. Standard warehouse settings apply.") };
        savedRows.Controls.Add(noSavedRules, 0, 0);
        var savedMapRows = new Dictionary<string, int>(StringComparer.Ordinal);
        foreach (var name in settings.Catalog.Keys.Union(settings.Rules.Keys, StringComparer.Ordinal).Order(StringComparer.Ordinal))
            savedMapRows.Add(name, savedMapRows.Count + 1);
        savedHeader.Controls.Add(Disclosure(ManagerLocalization.Translate("saved rules"), "ToggleWarehouseSavedRules", savedRows,
            layoutOwner: body, initiallyExpanded: hasRules), 0, 0);
        var savedTitle = RuleTitle(ManagerLocalization.Translate("Saved rules"));
        savedTitle.Anchor = AnchorStyles.Left;
        savedTitle.Margin = Padding.Empty;
        savedHeader.Controls.Add(savedTitle, 1, 0);
        body.Controls.Add(savedHeader);
        body.Controls.Add(savedRows);

        var reviewRows = Column();
        reviewRows.Name = "WarehouseRestrictionReview";
        reviewRows.Visible = false;
        body.Controls.Add(reviewRows);
        var reviewChecks = new Dictionary<ConfigStringListTable, CheckBox>();
        string? reviewedWeapon = null;

        Func<Control?>? returnToRule = null;
        var updatingReview = false;

        apply.Click += (_, _) => ApplySelection();
        addCustom.Click += (_, _) =>
        {
            var id = customId.Text.Trim();
            if (id.Length == 0) return;
            if (!WarehouseWeaponCatalog.Value.Entries.ContainsKey(id) && extraWeapons.Add(id)) weaponIndex = null;
            selectedWeapons.Add(id);
            customId.Clear();
            custom.Visible = false;
            selectedOnly = true;
            RefreshWeapons();
            RefreshSummary();
        };
        wireMatchToolbar(
            () =>
            {
                selectedWeapons.UnionWith(matches);
                RefreshWeapons();
                RefreshSummary();
            },
            () =>
            {
                selectedOnly = !selectedOnly;
                RefreshWeapons();
            },
            () =>
            {
                selectedWeapons.Clear();
                selectedOnly = false;
                RefreshWeapons();
                RefreshSummary();
            },
            FilterWeapons);
        var toolbarHeight = matchToolbar.Height;
        matchToolbar.SizeChanged += (_, _) =>
        {
            if (matchToolbar.Height == toolbarHeight) return;
            toolbarHeight = matchToolbar.Height;
            ResizeAirbaseViewport();
        };

        search.TextChanged += (_, _) => FilterWeapons();
        typeFilter.SelectedIndexChanged += (_, _) => FilterWeapons();
        void FilterWeapons()
        {
            selectedOnly = false;
            RefreshWeapons();
        }
        WireChoices(weapons, selectedWeapons, () =>
        {
            if (selectedOnly) RefreshWeapons();
            else updateMatchToolbar(matches.Length, selectedWeapons.Count, selectedOnly);
            RefreshSummary();
        });
        WireChoices(locations, selectedLocations, RefreshSummary);
        WireChoices(carriers, selectedLocations, RefreshSummary);
        var loadingSavedRule = false;
        mission.SelectedIndexChanged += (_, _) =>
        {
            if (loadingSavedRule) return;
            var clearedLocations = selectedLocations.Count > 0;
            selectedLocations.Clear();
            RefreshMapDetails(clearedLocations);
        };
        ReadRestrictions();
        foreach (var table in restrictionTables.Values) table.ManagedValuesChanged += RefreshRestrictions;
        WarehouseRestrictionEraChanged += RefreshRestrictions;
        WarehouseWeaponCatalogChanged += RefreshCatalog;
        root.Disposed += (_, _) =>
        {
            WarehouseRestrictionEraChanged -= RefreshRestrictions;
            WarehouseWeaponCatalogChanged -= RefreshCatalog;
            foreach (var table in restrictionTables.Values) table.ManagedValuesChanged -= RefreshRestrictions;
        };
        WarehouseRulesRestored += RestoreRules;
        root.Disposed += (_, _) => WarehouseRulesRestored -= RestoreRules;
        savedRows.SuspendLayout();
        foreach (var name in savedMapRows.Keys) RefreshSavedRules(name);
        noSavedRules.Visible = !hasRules;
        savedRows.ResumeLayout(true);
        RefreshWeapons();
        mission.SelectedIndex = 0;
        return root;

        Dictionary<string, string[]>? MissionRules() => mission.SelectedItem is string name &&
            settings.Rules.TryGetValue(name, out var rules) ? rules : null;

        int AirbaseHeightFor(int weaponHeight)
        {
            // Both cards have the same title and padding. Account for the controls below
            // each title so the last warehouse row ends level with the weapons list.
            var weaponHeader = searchRow.Height + searchRow.Margin.Vertical +
                matchToolbar.Height + matchToolbar.Margin.Vertical;
            var warehouseHeader = airbaseLabel.PreferredHeight + airbaseLabel.Margin.Vertical;
            var carrierSection = carriers.RowCount == 0 ? 0 :
                carrierLabel.PreferredHeight + carrierLabel.Margin.Vertical + carriers.Height;
            return Math.Max(locations.RowTemplate.Height, weaponHeight + weaponHeader - warehouseHeader - carrierSection);
        }

        void ResizeAirbaseViewport()
        {
            var height = AirbaseHeightFor(weapons.Height);
            if (locations.Height != height) locations.Height = height;
        }

        void RefreshCatalog()
        {
            var catalog = WarehouseWeaponCatalog.Value.Entries;
            extraWeapons.UnionWith(settings.Rules.Values.SelectMany(rules => rules.Keys)
                .Concat(selectedWeapons).Where(id => !catalog.ContainsKey(id)));
            weaponIndex = null;
            RefreshWeapons();
            foreach (var map in savedRows.Controls.OfType<WarehouseCard>())
                foreach (Control row in map.Controls)
                    if (row.Tag is SavedWarehouseRule rule) rule.Title.Text = WeaponLabel(rule.WeaponId);
            RefreshSummary();
        }

        void RefreshWeapons()
        {
            using var trace = WarehouseLayoutProbe.Enter("refresh weapon results");
            var query = new EquipmentSearchQuery(search.Text, WarehouseWeaponTypes[typeFilter.SelectedIndex].Prefix,
                hideMods: !_showModdedWeapons);
            weaponIndex ??= new EquipmentSearch<string>(EquipmentWeaponIds(extraWeapons), id => id, weapons: true);
            matches = weaponIndex.Filter(query);
            var visible = selectedOnly ? selectedWeapons.Order(StringComparer.Ordinal).ToArray() : matches;
            if (!((string[])weapons.Tag!).AsSpan().SequenceEqual(visible))
            {
                weapons.ClearCellHover();
                weapons.Tag = visible;
                if (weapons.RowCount != visible.Length) weapons.RowCount = visible.Length;
                if (visible.Length > 0 && weapons.FirstDisplayedScrollingRowIndex > 0)
                    weapons.FirstDisplayedScrollingRowIndex = 0;
                weapons.ClearSelection();
            }
            weapons.Invalidate();
            updateMatchToolbar(matches.Length, selectedWeapons.Count, selectedOnly);
        }

        void RefreshMapDetails(bool locationChecksChanged = false)
        {
            body.SuspendLayout();
            right.SuspendLayout();
            try
            {
                RefreshLocations(locationChecksChanged);
                RefreshSummary();
            }
            finally
            {
                right.ResumeLayout(true);
                EditorSection.RunLayoutPass(() => body.ResumeLayout(true));
            }
        }

        void RefreshChangedRules(string name)
        {
            body.SuspendLayout();
            savedRows.SuspendLayout();
            try
            {
                RefreshSavedRules(name);
                noSavedRules.Visible = savedRows.Controls.Count == 1;
                if (locationsByMission.ContainsKey(name)) RefreshLocationCache(name);
                if (Equals(mission.SelectedItem, name)) RefreshMapDetails();
            }
            finally
            {
                savedRows.ResumeLayout(true);
                EditorSection.RunLayoutPass(() => body.ResumeLayout(true));
            }
        }

        void RestoreRules(ConfigDocument changedDocument, string name, Dictionary<string, string[]>? previousRules)
        {
            if (!ReferenceEquals(changedDocument, document)) return;
            if (previousRules is null) settings.Rules.Remove(name);
            else
            {
                settings.Rules[name] = new(previousRules, StringComparer.Ordinal);
                var addedWeapon = false;
                foreach (var id in previousRules.Keys)
                    if (!WarehouseWeaponCatalog.Value.Entries.ContainsKey(id)) addedWeapon |= extraWeapons.Add(id);
                if (addedWeapon)
                {
                    weaponIndex = null;
                    RefreshWeapons();
                }
            }
            RefreshChangedRules(name);
        }

        (string[] Airbases, string[] Ships) BuildLocationRows(string name)
        {
            var savedNames = settings.Rules.TryGetValue(name, out var rules)
                ? rules.Values.SelectMany(names => names)
                : Enumerable.Empty<string>();
            var names = settings.Catalog[name].Concat(savedNames).Distinct(StringComparer.Ordinal)
                .ToLookup(value => value.StartsWith("CVN-", StringComparison.Ordinal) || value == "Tarawa");
            return (names[false].ToArray(), names[true].ToArray());
        }

        void RefreshLocationCache(string name)
        {
            var previous = locationsByMission[name];
            var updated = BuildLocationRows(name);
            locationsByMission[name] =
                (previous.Airbases.AsSpan().SequenceEqual(updated.Airbases) ? previous.Airbases : updated.Airbases,
                 previous.Ships.AsSpan().SequenceEqual(updated.Ships) ? previous.Ships : updated.Ships);
        }

        void RefreshLocations(bool checksChanged = false)
        {
            using var trace = WarehouseLayoutProbe.Enter("refresh warehouse results");
            var (airbases, ships) = locationsByMission[(string)mission.SelectedItem!];
            if (selectedLocations.Count > 0)
                checksChanged |= selectedLocations.RemoveWhere(value => !airbases.Contains(value, StringComparer.Ordinal) &&
                    !ships.Contains(value, StringComparer.Ordinal)) > 0;
            ShowLocationRows(locations, airbases, checksChanged);
            ShowLocationRows(carriers, ships, checksChanged);
            var carrierHeight = carriers.RowTemplate.Height * Math.Clamp(ships.Length, 1, 3);
            if (carriers.Height != carrierHeight) carriers.Height = carrierHeight;
            var hasCarriers = ships.Length > 0;
            carrierLabel.Visible = carriers.Visible = hasCarriers;
            ResizeAirbaseViewport();
        }

        void WireChoices(SmoothDataGridView list, HashSet<string> selected, Action changed)
        {
            void Toggle(int index)
            {
                if ((uint)index >= (uint)list.RowCount) return;
                var id = ((string[])list.Tag!)[index];
                if (!selected.Remove(id)) selected.Add(id);
                list.InvalidateRow(index);
                changed();
            }

            WireEquipmentChoiceToggle(list, Toggle);
        }

        void ShowLocationRows(SmoothDataGridView list, string[] values, bool checksChanged)
        {
            var current = (string[])list.Tag!;
            list.Tag = values;
            if (!ReferenceEquals(current, values) && !current.AsSpan().SequenceEqual(values))
            {
                list.ClearCellHover();
                if (list.RowCount != values.Length) list.RowCount = values.Length;
                if (values.Length > 0 && list.FirstDisplayedScrollingRowIndex > 0)
                    list.FirstDisplayedScrollingRowIndex = 0;
                list.ClearSelection();
                list.Invalidate();
            }
            else if (checksChanged) list.Invalidate();
        }

        void RefreshSummary()
        {
            var rules = MissionRules();
            var add = 0;
            var update = 0;
            if (selectedLocations.Count > 0)
            {
                foreach (var id in selectedWeapons)
                {
                    if (rules is null || !rules.TryGetValue(id, out var current) || current.Length == 0) add++;
                    else if (!selectedLocations.SetEquals(current)) update++;
                }
            }

            var changes = new List<string>();
            if (add > 0) changes.Add(add == 1 ? ManagerLocalization.Translate("Add 1 rule") : ManagerLocalization.Translate("Add {0} rules", add));
            if (update > 0) changes.Add(update == 1 ? ManagerLocalization.Translate("Update 1 rule") : ManagerLocalization.Translate("Update {0} rules", update));
            summary.Text = changes.Count > 0 ? string.Join(" · ", changes) : ManagerLocalization.Translate("No rule changes");
            detail.Text = selectedLocations.Count == 1
                ? ManagerLocalization.Translate("{0} selected · 1 warehouse allowed", selectedWeapons.Count)
                : ManagerLocalization.Translate("{0} selected · {1} warehouses allowed", selectedWeapons.Count, selectedLocations.Count);
            if (update > 0)
                detail.Text = ManagerLocalization.Translate("{0}. Updating replaces the existing warehouse list.", detail.Text);
            detail.Tag = update > 0;
            detail.ForeColor = update > 0 ? UndoMutedText : HelpTextColor;
            var restrictedCount = 0;
            string? firstRestricted = null;
            foreach (var id in selectedWeapons)
            {
                if (!restrictions.ContainsKey(id)) continue;
                firstRestricted ??= id;
                restrictedCount++;
            }
            var canReview = false;
            if (firstRestricted is not null)
            {
                var restriction = restrictions[firstRestricted];
                var otherCount = restrictedCount - 1;
                var weapon = WeaponLabel(firstRestricted);
                selectionWarning.Text = restriction.Key == "ForbiddWeaponsInAllEra"
                    ? ManagerLocalization.Translate("{0} {1}. This location rule has no effect.", weapon, restriction.Reason)
                    : ManagerLocalization.Translate("{0} {1}. This location rule has no effect in this era.", weapon, restriction.Reason);
                if (otherCount > 0)
                    selectionWarning.Text += " " + (otherCount == 1
                        ? ManagerLocalization.Translate("1 more selected weapon is also restricted or forbidden.")
                        : ManagerLocalization.Translate("{0} more selected weapons are also restricted or forbidden.", otherCount));
                canReview = CanReviewRestriction(restriction.Key);
            }
            summary.Visible = firstRestricted is null;
            selectionWarning.Visible = firstRestricted is not null;
            selectionReview.Visible = canReview;
            selectionReview.Tag = canReview ? (Action)(() => ReviewRestriction(firstRestricted!, () => selectionReview)) : null;
            apply.Enabled = add + update > 0;
        }

        void ApplySelection()
        {
            if (!apply.Enabled || mission.SelectedItem is not string name) return;
            CommitRules(name, rules =>
            {
                var warehouseNames = selectedLocations.Order(StringComparer.Ordinal).ToArray();
                foreach (var id in selectedWeapons)
                {
                    if (!rules.TryGetValue(id, out var current) || !selectedLocations.SetEquals(current))
                        rules[id] = warehouseNames;
                }
            });
        }

        void RefreshSavedRules(string name)
        {
            var mapRow = savedMapRows[name];
            savedRows.GetControlFromPosition(0, mapRow)?.Dispose();
            settings.Rules.TryGetValue(name, out var rules);
            var count = rules?.Values.Count(names => names.Length > 0) ?? 0;
            if (savedCounts.GetValueOrDefault(name) != count)
            {
                savedCounts[name] = count;
                mission.Invalidate();
            }
            if (count == 0 || rules is null) return;

            var view = RuleCard();
            var mapHeading = RuleHeading();
            mapHeading.Controls.Add(RuleTitle(name));
            view.Controls.Add(mapHeading, 0, 0);
            foreach (var (id, names) in rules.OrderBy(rule => rule.Key, StringComparer.Ordinal))
            {
                if (names.Length == 0) continue;
                var ruleRow = new TableLayoutPanel
                {
                    Name = "WarehouseSavedRule", Dock = DockStyle.Top,
                    AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink, ColumnCount = 3,
                    Padding = new Padding(Zoomed(10), Zoomed(8), Zoomed(10), Zoomed(8)), Margin = Padding.Empty
                };
                DrawRuleDivider(ruleRow);
                ruleRow.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
                ruleRow.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
                ruleRow.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
                var text = Column();
                var caption = Row();
                caption.Margin = Padding.Empty;
                var ruleTitle = RuleTitle(WeaponLabel(id));
                caption.Controls.Add(ruleTitle);
                text.Controls.Add(caption);
                var warehouseNames = new Label
                {
                    Name = "WarehouseRuleLocations", AutoSize = true, Font = GetConfigValueFont(.6f),
                    Margin = new Padding(0, Zoomed(2), 0, 0), Text = ManagerLocalization.Translate("Allowed warehouses · {0}", string.Join(", ", names))
                };
                text.Controls.Add(warehouseNames);
                var badge = WarningLabel("");
                badge.Name = "WarehouseRestrictionBadge";
                badge.Margin = new Padding(Zoomed(8), 0, 0, 0);
                badge.Padding = new Padding(Zoomed(6), Zoomed(1), Zoomed(6), Zoomed(1));
                badge.Anchor = AnchorStyles.Left;
                badge.SizeChanged += (_, _) => RoundRuleBadge(badge);
                RoundRuleBadge(badge);
                caption.Controls.Add(badge);
                var review = RestrictionLink(ManagerLocalization.Translate("Review restriction"));
                review.Tag = (Action)(() => ReviewRestriction(id, () => FindSavedReviewTarget(name, id)));
                text.Controls.Add(review);
                var rule = new SavedWarehouseRule(id, ruleTitle, badge, review);
                ruleRow.Tag = rule;
                UpdateRuleRestriction(rule);
                text.SizeChanged += (_, _) => warehouseNames.MaximumSize = new Size(Math.Max(1, text.Width - Zoomed(8)), 0);
                ruleRow.Controls.Add(text, 0, 0);
                var edit = RuleAction(ManagerLocalization.Translate("Edit"), () =>
                {
                    loadingSavedRule = true;
                    try { mission.SelectedItem = name; }
                    finally { loadingSavedRule = false; }
                    selectedWeapons.Clear();
                    selectedWeapons.Add(id);
                    selectedLocations.Clear();
                    selectedLocations.UnionWith(names);
                    selectedOnly = true;
                    RefreshWeapons();
                    RefreshMapDetails(locationChecksChanged: true);
                });
                edit.Name = "WarehouseEditRule";
                edit.Enabled = settings.Catalog.ContainsKey(name);
                ruleRow.Controls.Add(edit, 1, 0);
                var remove = RuleAction(ManagerLocalization.Translate("Remove"), () =>
                {
                    if (!CommitRules(name, edited => edited.Remove(id)) || !Equals(mission.SelectedItem, name)) return;
                    selectedWeapons.Remove(id);
                    RefreshWeapons();
                    RefreshSummary();
                });
                remove.Margin = new Padding(Zoomed(4), 0, 0, 0);
                ruleRow.Controls.Add(remove, 2, 0);
                view.Controls.Add(ruleRow);
            }

            ApplyThemeToControl(view, restyleButtons: false);
            savedRows.Controls.Add(view, 0, mapRow);
        }

        void UpdateRuleRestriction(SavedWarehouseRule rule)
        {
            var restricted = restrictions.TryGetValue(rule.WeaponId, out var restriction);
            rule.Badge.Text = restricted ? restriction.Badge : "";
            rule.Badge.Visible = restricted;
            rule.Review.Visible = restricted && CanReviewRestriction(restriction.Key);
        }

        void ReadRestrictions()
        {
            restrictions.Clear();
            var era = ConfigConditions.Normalize(ConfigConditions.FindSource(document, "Era")?.ValueText ?? "");
            var (key, eraLabel) = era switch
            {
                "Coldwar" => ("restrictedWeapons", ManagerLocalization.Translate("Cold War")),
                "Gulfwar" => ("restrictedWeapons", ManagerLocalization.Translate("Gulf War")),
                "Vietnam" => (restrictionTables.ContainsKey("restrictedWeaponsVietnam") ? "restrictedWeaponsVietnam" : "restrictedWeapons", ManagerLocalization.Translate("Vietnam")),
                _ => ("", "")
            };
            AddRestrictions("ForbiddWeaponsInAllEra", ManagerLocalization.Translate("Forbidden in all eras"),
                ManagerLocalization.Translate("is forbidden in all eras"));
            eraRestrictionKey = key;
            AddRestrictions(key, ManagerLocalization.Translate("Inactive in {0}", eraLabel),
                ManagerLocalization.Translate("is restricted in {0}", eraLabel));
        }

        void AddRestrictions(string key, string badge, string reason)
        {
            if (!restrictionTables.TryGetValue(key, out var table)) return;
            foreach (var item in table.Items)
                restrictions.TryAdd(item.Value, (key, badge, reason));
        }

        void RefreshRestrictions()
        {
            if (!ReferenceEquals(document, _document)) return;
            ReadRestrictions();
            body.SuspendLayout();
            savedRows.SuspendLayout();
            summaryText.SuspendLayout();
            try
            {
                foreach (var map in savedRows.Controls.OfType<WarehouseCard>())
                    foreach (Control row in map.Controls)
                        if (row.Tag is SavedWarehouseRule rule) UpdateRuleRestriction(rule);
                RefreshSummary();
            }
            finally
            {
                summaryText.ResumeLayout(true);
                savedRows.ResumeLayout(true);
                EditorSection.RunLayoutPass(() => body.ResumeLayout(true));
            }
            RefreshReviewChecks();
        }

        bool CanReviewRestriction(string key) =>
            restrictionTables.TryGetValue(key, out var table) &&
            (!table.GuiTesting || _testingUnlocked) &&
            (string.IsNullOrWhiteSpace(table.GuiVisibleWhen) || VisibleWhenMatches(document, table.GuiVisibleWhen));

        bool IsCurrentRestriction(string key) => key == "ForbiddWeaponsInAllEra" || key == eraRestrictionKey;

        void ReviewRestriction(string id, Func<Control?> origin)
        {
            reviewedWeapon = id;
            returnToRule = origin;
            foreach (Control old in reviewRows.Controls.Cast<Control>().ToArray()) old.Dispose();
            reviewChecks.Clear();

            foreach (var table in restrictionTables.Values
                         .Where(table => IsCurrentRestriction(table.Key) && CanReviewRestriction(table.Key) &&
                             FindActiveStringListItem(table, id) is not null)
                         .OrderBy(table => table.Key == "ForbiddWeaponsInAllEra"))
            {
                var view = RuleCard();
                var header = RuleHeading();
                header.ColumnCount = 2;
                header.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
                header.Controls.Add(RuleTitle(table.GuiLabel ?? GetConfiguredGroupLabel(table.Key)), 0, 0);
                var back = RestrictionLink(ManagerLocalization.Translate("Back to location rule"));
                back.Name = "WarehouseRestrictionBack:" + table.Key;
                back.Margin = new Padding(Zoomed(8), 0, 0, 0);
                back.Anchor = AnchorStyles.Right;
                back.Tag = (Action)CloseReview;
                header.Controls.Add(back, 1, 0);
                view.Controls.Add(header, 0, 0);

                var row = new WeatherCheckBox
                {
                    Name = "WarehouseReviewedWeapon:" + table.Key,
                    AccessibleName = WeaponLabel(id), Text = WeaponLabel(id), Checked = true,
                    AutoSize = true, Dock = DockStyle.Top, Margin = Padding.Empty,
                    Padding = new Padding(Zoomed(12), Zoomed(9), Zoomed(10), Zoomed(9)),
                    Font = GetConfigValueFont(1.8f), UseVisualStyleBackColor = false
                };
                row.CheckedChanged += (_, _) =>
                {
                    if (updatingReview || !ReferenceEquals(document, _document)) return;
                    var active = FindEquipmentGrid("EquipmentActive:" + table.Key);
                    var available = FindEquipmentGrid("EquipmentChoices:" + table.Key);
                    if (row.Checked)
                    {
                        var commented = table.CommentedItems.FirstOrDefault(item => item.Value == id);
                        ActivateStringListItemRow(table, active, available,
                            new StringListBucketItem(id, commented, IsActive: false, CatalogOnly: commented is null, IsNew: false));
                    }
                    else if (FindActiveStringListItem(table, id) is { } item)
                    {
                        DeactivateStringListItemRow(table, active, available,
                            new StringListBucketItem(id, item, IsActive: true, CatalogOnly: false, IsNew: false));
                    }
                    if (row.Checked != (FindActiveStringListItem(table, id) is not null)) RefreshReviewChecks();
                };
                DrawRuleDivider(row);
                view.Controls.Add(row, 0, 1);
                reviewRows.Controls.Add(view);
                reviewChecks.Add(table, row);
                ApplyThemeToControl(view, restyleButtons: false);
            }

            reviewRows.Visible = reviewChecks.Count > 0;
            if (reviewChecks.Values.FirstOrDefault() is not { } first) return;
            _formHost.PerformLayout();
            first.Focus();
            _formHost.ScrollControlIntoView(reviewRows);
            WeatherScrollHost.SynchronizeParent(_formHost);
        }

        DataGridView? FindEquipmentGrid(string name) =>
            _formHost.Controls.Find(name, true).OfType<DataGridView>().FirstOrDefault();

        Control? FindSavedReviewTarget(string missionName, string id)
        {
            var map = savedRows.GetControlFromPosition(0, savedMapRows[missionName]);
            var row = map?.Controls.Cast<Control>().FirstOrDefault(control =>
                control.Tag is SavedWarehouseRule rule && rule.WeaponId == id);
            if (row?.Tag is SavedWarehouseRule savedRule && savedRule.Review.CanFocus) return savedRule.Review;
            return row?.Controls.OfType<Button>().FirstOrDefault(button => button.Enabled && button.Name == "WarehouseEditRule");
        }

        void CloseReview()
        {
            reviewRows.Visible = false;
            reviewedWeapon = null;
            var origin = returnToRule?.Invoke();
            returnToRule = null;
            var target = origin is { CanFocus: true } ? origin : savedHeader.Controls[0];
            _formHost.PerformLayout();
            _formHost.ScrollControlIntoView(target);
            target.Focus();
            WeatherScrollHost.SynchronizeParent(_formHost);
        }

        void RefreshReviewChecks()
        {
            if (reviewedWeapon is not { } id) return;
            if (reviewChecks.Keys.Any(table => !IsCurrentRestriction(table.Key) || !CanReviewRestriction(table.Key)))
            {
                CloseReview();
                return;
            }
            var focusWasInReview = reviewRows.ContainsFocus;
            CheckBox? remaining = null;
            updatingReview = true;
            reviewRows.SuspendLayout();
            try
            {
                foreach (var (table, check) in reviewChecks)
                {
                    var active = FindActiveStringListItem(table, id) is not null;
                    check.Checked = active;
                    check.Parent!.Visible = active;
                    if (active) remaining ??= check;
                }
            }
            finally
            {
                reviewRows.ResumeLayout(true);
                updatingReview = false;
            }
            if (remaining is null) CloseReview();
            else if (focusWasInReview && !reviewRows.ContainsFocus) remaining.Focus();
        }

        Label WarningLabel(string value) => new()
        {
            Name = "WarehouseRestrictionWarning", Text = value, AutoSize = true,
            Font = GetConfigValueFont(.6f), ForeColor = UndoMutedText, Margin = Padding.Empty
        };

        WarehouseCard RuleCard()
        {
            var card = new WarehouseCard(Zoomed(5))
            {
                Padding = new Padding(1), Margin = new Padding(0, 0, 0, Zoomed(10))
            };
            card.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
            return card;
        }

        TableLayoutPanel RuleHeading()
        {
            var header = Column();
            header.Name = "WarehouseRuleHeading";
            header.Padding = new Padding(Zoomed(10), Zoomed(9), Zoomed(10), Zoomed(9));
            return header;
        }

        Label RuleTitle(string text) => new()
        {
            AutoSize = true, Text = text, Font = GetConfigValueFont(1.8f, FontStyle.Bold),
            Anchor = AnchorStyles.Left, Margin = Padding.Empty
        };

        PreviewButton RuleAction(string text, Action? action = null)
        {
            var button = ActionButton(text, action);
            button.Anchor = AnchorStyles.Right;
            button.Margin = Padding.Empty;
            button.Font = GetConfigValueFont(1.8f);
            button.Padding = new Padding(Zoomed(9), 0, Zoomed(9), 0);
            button.MinimumSize = new Size(0, Zoomed(34));
            return button;
        }

        void RoundRuleBadge(Label badge)
        {
            if (badge.Width < Zoomed(6) || badge.Height < Zoomed(6)) return;
            using var rounded = ConfigSearchSurface.RoundedRectangle(badge.ClientRectangle, Zoomed(3));
            var previous = badge.Region;
            badge.Region = new Region(rounded);
            previous?.Dispose();
        }

        void DrawRuleDivider(Control row) => row.Paint += (_, e) =>
        {
            using var border = new Pen(BorderColor);
            e.Graphics.DrawLine(border, 0, 0, row.Width, 0);
        };


        bool CommitRules(string name, Action<Dictionary<string, string[]>> edit)
        {
            if (!ReferenceEquals(document, _document) ||
                !document.TryGetTableBlockText(WarehouseWeaponLocations.RulesKey, out var previous)) return false;

            settings.Rules.TryGetValue(name, out var previousRules);
            var edited = previousRules is null
                ? new Dictionary<string, string[]>(StringComparer.Ordinal)
                : new Dictionary<string, string[]>(previousRules, StringComparer.Ordinal);
            edit(edited);
            settings.Rules[name] = edited;
            if (!document.SetWarehouseWeaponRulesText(settings.RenderMissionRules(previous, name)))
            {
                if (previousRules is null) settings.Rules.Remove(name);
                else settings.Rules[name] = previousRules;
                return false;
            }

            SetUndoAction(UndoDescription("Ui.Common.WarehouseWeaponLocations2"), () =>
            {
                if (document.SetWarehouseWeaponRulesText(previous))
                    WarehouseRulesRestored?.Invoke(document, name, previousRules);
            });
            SetChangedStatus();
            RefreshChangedRules(name);
            return true;
        }

        TableLayoutPanel Column()
        {
            var panel = new EditorLayoutPanel
            {
                Dock = DockStyle.Top, AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink,
                ColumnCount = 1, Margin = Padding.Empty
            };
            panel.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
            return panel;
        }

        FlowLayoutPanel Row() => new()
        {
            Dock = DockStyle.Top, AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink,
            WrapContents = true, Margin = Padding.Empty
        };
        WarehouseCard PickerCard(string title)
        {
            var card = new WarehouseCard(Zoomed(5), shaded: true)
            {
                Dock = DockStyle.Fill, Padding = new Padding(Zoomed(10))
            };
            card.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
            var label = Title(title);
            label.Margin = new Padding(0, 0, 0, Zoomed(7));
            card.Controls.Add(label);
            return card;
        }
        Label Title(string text) => new() { AutoSize = true, Text = text, Font = GetConfigValueFont(1.2f, FontStyle.Bold) };
        Label Subheading(string text) => new()
        {
            AutoSize = true, Name = "WarehousePickerSubheading", Text = text, Font = GetConfigValueFont(-.4f, FontStyle.Bold),
            Margin = new Padding(0, 0, 0, Zoomed(2))
        };

        PreviewButton Disclosure(string label, string name, Control content, Action<bool>? update = null,
            Control? layoutOwner = null, bool initiallyExpanded = true)
        {
            var expanded = initiallyExpanded;
            var toggle = ActionButton(expanded ? "▾" : "▸");
            toggle.Name = name;
            toggle.AccessibleName = expanded ? ManagerLocalization.Translate("Collapse {0}", label) : ManagerLocalization.Translate("Expand {0}", label);
            content.Visible = expanded;
            update?.Invoke(expanded);
            toggle.Font = GetConfigValueFont(2.85f, FontStyle.Bold);
            toggle.Anchor = AnchorStyles.Left;
            toggle.Padding = Padding.Empty;
            toggle.FlatAppearance.BorderSize = 0;
            toggle.MinimumSize = new Size(Zoomed(24), Zoomed(25));
            if (layoutOwner is not null)
            {
                toggle.Size = toggle.GetPreferredSize(Size.Empty);
                toggle.AutoSize = false;
            }
            toggle.Click += (_, _) =>
            {
                expanded = !expanded;
                EditorSection.RunLayoutPass(() =>
                {
                    layoutOwner?.SuspendLayout();
                    try
                    {
                        toggle.Text = expanded ? "▾" : "▸";
                        toggle.AccessibleName = expanded ? ManagerLocalization.Translate("Collapse {0}", label) : ManagerLocalization.Translate("Expand {0}", label);
                        content.Visible = expanded;
                        update?.Invoke(expanded);
                    }
                    finally
                    {
                        layoutOwner?.ResumeLayout(true);
                    }
                });
            };
            return toggle;
        }

        PreviewButton ActionButton(string label, Action? action = null) => MakeWarehouseActionButton(label, action);
    }

    private static string EquipmentMatchCount(int count) => count == 1
        ? ManagerLocalization.Translate("1 match") : ManagerLocalization.Translate("{0} matches", count);

    private (Font Font, int Height) EquipmentRowMetrics(bool flightTemplate = false)
    {
        var font = GetGridFont(flightTemplate ? .6f : 1.6f);
        return (font, Math.Max(Zoomed(30), font.Height + Zoomed(7)));
    }

    private SmoothDataGridView MakeEquipmentChoiceGrid(string name, string label,
        Func<DataGridView, int, string?>? statusText = null, bool virtualMode = false,
        Func<DataGridView, int, string?>? dcsId = null, Func<DataGridView, int, string?>? pendingStatus = null,
        Func<int, bool>? flightTemplateCanToggle = null, Func<int, bool>? flightTemplateIsSelected = null)
    {
        var (rowFont, rowHeight) = EquipmentRowMetrics(flightTemplateCanToggle is not null);
        var weaponGrid = dcsId is not null && flightTemplateCanToggle is null;
        var badgeFont = pendingStatus is null && !weaponGrid ? rowFont : GetGridFont(-1f, FontStyle.Bold);
        var annotationGap = Zoomed(6);
        var badgePadding = Zoomed(4);
        var activatedCaption = statusText is null ? "" : ManagerLocalization.Translate("Activated for AI");
        var usedCaption = statusText is null ? "" : ManagerLocalization.Translate("Used by AI");
        var newCaption = statusText is null ? "" : ManagerLocalization.Translate("New");
        var addedCaption = pendingStatus is null ? "" : ManagerLocalization.Translate("ADDED");
        var removedCaption = pendingStatus is null ? "" : ManagerLocalization.Translate("REMOVED");
        var checkboxSize = GridCheckboxSize;
        var checkWidth = Math.Max(Zoomed(24), checkboxSize + Zoomed(10));
        var badgeRadius = Zoomed(3);
        var badgeHeightPadding = Zoomed(2);
        const TextFormatFlags badgeMeasure = TextFormatFlags.SingleLine | TextFormatFlags.NoPadding | TextFormatFlags.NoPrefix;
        var modSize = !weaponGrid ? Size.Empty :
            TextRenderer.MeasureText("MOD", badgeFont, Size.Empty, badgeMeasure);
        var addedSize = flightTemplateCanToggle is null ? Size.Empty :
            TextRenderer.MeasureText(addedCaption, badgeFont, Size.Empty, badgeMeasure);
        var removedSize = flightTemplateCanToggle is null ? Size.Empty :
            TextRenderer.MeasureText(removedCaption, badgeFont, Size.Empty, badgeMeasure);
        var importedNewCaption = flightTemplateCanToggle is null ? "" : ManagerLocalization.Translate("NEW");
        var importedNewSize = flightTemplateCanToggle is null ? Size.Empty :
            TextRenderer.MeasureText(importedNewCaption, badgeFont, Size.Empty, badgeMeasure);
        var list = new SmoothDataGridView
        {
            HoverOutlineRadius = Zoomed(4),
            CheckboxSize = checkboxSize,
            CheckboxStroke = Zoomed(2),
            EquipmentRowId = dcsId ?? statusText,
            EquipmentRowChange = pendingStatus,
            Name = name, AccessibleName = label, Dock = DockStyle.Top, Margin = Padding.Empty,
            AllowUserToAddRows = false, AllowUserToDeleteRows = false, AllowUserToResizeColumns = false,
            AllowUserToResizeRows = false, ReadOnly = true, VirtualMode = virtualMode, MultiSelect = false, StandardTab = true, RowHeadersVisible = false,
            ColumnHeadersVisible = false, ScrollBars = ScrollBars.Vertical, BorderStyle = BorderStyle.None,
            RowTemplate = { Height = rowHeight }, CellBorderStyle = DataGridViewCellBorderStyle.None,
            DefaultCellStyle = { Font = rowFont },
            SelectionMode = DataGridViewSelectionMode.FullRowSelect
        };
        var selectedColumn = new DataGridViewCheckBoxColumn
        {
            HeaderText = ManagerLocalization.Translate("Selected"), Width = checkWidth, MinimumWidth = checkWidth, FlatStyle = FlatStyle.Flat
        };
        list.Columns.Add(selectedColumn);
        list.Columns.Add(new DataGridViewTextBoxColumn
        {
            HeaderText = label, AutoSizeMode = DataGridViewAutoSizeColumnMode.Fill,
            SortMode = DataGridViewColumnSortMode.NotSortable
        });
        if (dcsId is not null)
        {
            list.CellToolTipTextNeeded += (_, e) =>
            {
                if (e.RowIndex >= 0 && e.ColumnIndex >= 0)
                    e.ToolTipText = dcsId(list, e.RowIndex) ?? "";
            };
        }
        list.CellPainting += (_, e) =>
        {
            if (e.RowIndex < 0 || e.ColumnIndex < 0 || e.Graphics is not { } graphics) return;
            var isChecked = e.ColumnIndex == 0
                ? e.Value is true
                : list.Rows[e.RowIndex].Cells[0].Value is true;
            var bounds = e.CellBounds;
            if (flightTemplateCanToggle is not null)
            {
                var pending = e.ColumnIndex == 1 ? pendingStatus?.Invoke(list, e.RowIndex) : null;
                var size = pending switch { "NEW" => importedNewSize, "ADDED" => addedSize, _ => removedSize };
                var caption = pending switch { "NEW" => importedNewCaption, "ADDED" => addedCaption, "REMOVED" => removedCaption, _ => pending };
                var badgeSize = new Size(size.Width + 2 * badgePadding, size.Height + badgeHeightPadding);
                PaintAiFlightCell(list, e, rowFont, isChecked, flightTemplateCanToggle(e.RowIndex),
                    list.IsCellHovered(e.ColumnIndex, e.RowIndex), flightTemplateIsSelected?.Invoke(e.RowIndex) == true,
                    pending, badgeFont, badgeSize, badgeRadius, annotationGap, caption);
                return;
            }
            var background = isChecked ? ConfigSearchSurface.ColorBlend(EditorBackground, SelectionBackground, .45f) : EditorBackground;
            var hit = false;
            var current = false;
            var foreground = PrimaryTextColor;
            if (isChecked && EquipmentChecklists.TryGetValue(list, out var search)
                && search.IsActiveHit(list, e.RowIndex))
            {
                hit = true;
                current = search.IsCurrentHit(e.RowIndex);
                background = Color.FromArgb(10, 75, 80);
                foreground = Color.FromArgb(237, 244, 252);
            }
            using var fill = new SolidBrush(background);
            graphics.FillRectangle(fill, bounds);
            using var border = new Pen(BorderColor);
            graphics.DrawLine(border, bounds.Left, bounds.Bottom - 1, bounds.Right, bounds.Bottom - 1);
            if (e.ColumnIndex == 0)
            {
                list.PaintGridCheckbox(e, isChecked, !list.Enabled);
            }
            else
            {
                var flags = TextFormatFlags.SingleLine | TextFormatFlags.EndEllipsis |
                    TextFormatFlags.VerticalCenter | TextFormatFlags.NoPadding | TextFormatFlags.NoPrefix;
                var textBounds = Rectangle.Inflate(bounds, -Zoomed(2), 0);
                if (hit && textBounds.Width > Zoomed(36))
                {
                    var size = Zoomed(14);
                    textBounds.Width -= size + 2 * annotationGap;
                    ConfigSearchSurface.DrawSearchIcon(graphics, foreground, size,
                        textBounds.Right + annotationGap, bounds.Top + (bounds.Height - size) / 2f);
                }
                var label = e.FormattedValue as string ?? "";
                if (textBounds.Width > 0)
                {
                    var status = statusText?.Invoke(list, e.RowIndex);
                    var pending = pendingStatus?.Invoke(list, e.RowIndex);
                    var isMod = weaponGrid && dcsId!(list, e.RowIndex) is { } id && WarehouseWeaponCatalog.Value.ModIds.Contains(id);
                    // Leave room for both badges on narrow rows, shortening the label first.
                    var trailingBudget = isMod && pending is not null
                        ? Math.Max(textBounds.Width / 2, textBounds.Width - Zoomed(32))
                        : textBounds.Width / 2;
                    var trailingSpace = trailingBudget;
                    var pendingCaption = pending switch { "ADDED" => addedCaption, "REMOVED" => removedCaption, _ => pending };
                    var badgeSize = pending is null ? Size.Empty : TextRenderer.MeasureText(graphics, pendingCaption, badgeFont, textBounds.Size, flags);
                    var badgeWidth = pending is null ? 0 : badgeSize.Width + badgePadding * 2;
                    if (badgeWidth + annotationGap > trailingSpace) badgeWidth = 0;
                    if (badgeWidth > 0) trailingSpace -= badgeWidth + annotationGap;
                    var modWidth = isMod ? modSize.Width + 2 * badgePadding : 0;
                    if (modWidth + annotationGap > trailingSpace) modWidth = 0;
                    if (modWidth > 0) trailingSpace -= modWidth + annotationGap;
                    var statusCaption = status switch
                    {
                        "Activated for AI" => activatedCaption,
                        "Used by AI" => usedCaption,
                        "New" => newCaption,
                        _ => status
                    };
                    var annotation = statusCaption is null ? "" : "· " + statusCaption;
                    var annotationWidth = status is null ? 0 : Math.Min(Math.Max(0, trailingSpace - annotationGap),
                        TextRenderer.MeasureText(graphics, annotation, rowFont, textBounds.Size, flags).Width);
                    if (annotationWidth > 0) trailingSpace -= annotationWidth + annotationGap;
                    var labelBounds = textBounds;
                    labelBounds.Width -= trailingBudget - trailingSpace;
                    TextRenderer.DrawText(graphics, label, rowFont, labelBounds, foreground, flags);
                    if (modWidth > 0 || badgeWidth > 0 || annotationWidth > 0)
                    {
                        var x = labelBounds.X + Math.Min(labelBounds.Width,
                            TextRenderer.MeasureText(graphics, label, rowFont, labelBounds.Size, flags).Width) + annotationGap;
                        if (modWidth > 0)
                        {
                            var height = Math.Min(modSize.Height + badgeHeightPadding, textBounds.Height);
                            var modBounds = new Rectangle(x, textBounds.Y + (textBounds.Height - height) / 2, modWidth, height);
                            PaintEquipmentChangeBadge(graphics, "MOD", badgeFont, modBounds, badgeRadius);
                            x += modWidth + annotationGap;
                        }
                        if (badgeWidth > 0)
                        {
                            var height = Math.Min(badgeSize.Height + badgeHeightPadding, textBounds.Height);
                            var badgeBounds = new Rectangle(x, textBounds.Y + (textBounds.Height - height) / 2, badgeWidth, height);
                            PaintEquipmentChangeBadge(graphics, pending!, badgeFont, badgeBounds, badgeRadius, pendingCaption);
                            x += badgeWidth + annotationGap;
                        }
                        if (annotationWidth > 0)
                        {
                            var annotationBounds = new Rectangle(x, textBounds.Y, annotationWidth, textBounds.Height);
                            var annotationColor = status is "Used by AI" or "Activated for AI" ? BrandColor : HelpTextColor;
                            TextRenderer.DrawText(graphics, annotation, rowFont, annotationBounds, hit ? foreground : annotationColor, flags);
                        }
                    }
                }
                if (list.Focused && list.CurrentCell?.RowIndex == e.RowIndex && InputChrome.KeyboardInputActive)
                    ControlPaint.DrawFocusRectangle(graphics, Rectangle.Inflate(bounds, -1, -1), foreground, background);
            }
            if (current)
            {
                using var outline = new Pen(Color.FromArgb(69, 213, 223));
                var edge = e.ColumnIndex == 0 ? bounds.Left : bounds.Right - 1;
                graphics.DrawLine(outline, bounds.Left, bounds.Top, bounds.Right - 1, bounds.Top);
                graphics.DrawLine(outline, bounds.Left, bounds.Bottom - 1, bounds.Right - 1, bounds.Bottom - 1);
                graphics.DrawLine(outline, edge, bounds.Top, edge, bounds.Bottom - 1);
            }
            e.Handled = true;
        };
        return list;

    }

    private static void PaintEquipmentChangeBadge(Graphics graphics, string status, Font font, Rectangle bounds, int radius, string? caption = null)
    {
        var dark = IsDarkPalette();
        var (background, foreground) = status switch
        {
            "NEW" => (GetNewBadgeBackColor(), GetNewBadgeTextColor()),
            "ADDED" => dark ? (Color.FromArgb(35, 61, 53), Color.FromArgb(160, 230, 191))
                            : (Color.FromArgb(212, 240, 225), Color.FromArgb(11, 87, 56)),
            _ => dark ? (Color.FromArgb(69, 53, 34), Color.FromArgb(255, 207, 135))
                      : (Color.FromArgb(250, 233, 201), Color.FromArgb(120, 67, 0))
        };
        using var fill = new SolidBrush(background);
        using var shape = ConfigSearchSurface.RoundedRectangle(bounds, radius);
        graphics.FillPath(fill, shape);
        TextRenderer.DrawText(graphics, caption ?? status, font, bounds, foreground,
            TextFormatFlags.SingleLine | TextFormatFlags.EndEllipsis | TextFormatFlags.VerticalCenter |
            TextFormatFlags.NoPadding | TextFormatFlags.NoPrefix | TextFormatFlags.HorizontalCenter);
    }

    internal static void PaintEquipmentCheckbox(Graphics graphics, Rectangle check, int stroke, bool isChecked,
        bool locked, bool mixed = false, bool hovered = false, bool pressed = false)
    {
        var size = check.Width;
        var fill = isChecked ? ConfigSearchSurface.ColorBlend(BrandColor, Color.White, .32f) : InputBackground;
        if (locked)
            fill = isChecked ? ConfigSearchSurface.ColorBlend(fill, EditorBackground, .38f)
                : ConfigSearchSurface.ColorBlend(fill, HelpTextColor, .18f);
        else if (pressed)
            fill = ConfigSearchSurface.ColorBlend(fill, BrandColor, .4f);
        using var border = new Pen(hovered ? InteractionHoverColor : BorderColor, hovered ? InteractionHoverWidth : 1);
        using var checkFill = new SolidBrush(fill);
        graphics.FillRectangle(checkFill, check);
        graphics.DrawRectangle(border, check);
        if (!isChecked) return;

        using var mark = new Pen(Color.FromArgb(20, 40, 60), stroke);
        if (mixed)
        {
            graphics.DrawLine(mark, check.X + size / 4, check.Y + size / 2, check.X + size * 3 / 4, check.Y + size / 2);
            return;
        }
        var start = new Point(check.X + size / 5, check.Y + size / 2);
        var middle = new Point(check.X + size * 2 / 5, check.Y + size * 3 / 4);
        var end = new Point(check.X + size * 4 / 5, check.Y + size / 4);
        graphics.DrawLine(mark, start, middle);
        graphics.DrawLine(mark, middle, end);
    }

    private Control MakeEquipmentListResizeGrip(DataGridView grid, DataGridView? pairedGrid, Control layout,
        int defaultRows, Func<int, int>? pairedHeightFor = null, int minimumRows = 3, string? preferenceKey = null)
    {
        const int maximumRows = 30;
        var grip = new EquipmentListResizeGrip
        {
            Name = "EquipmentResize:" + grid.Name,
            AccessibleName = pairedGrid is null ? ManagerLocalization.Translate("Resize {0}", grid.AccessibleName)
                : ManagerLocalization.Translate("Resize {0} and {1}", grid.AccessibleName, pairedGrid.AccessibleName),
            AccessibleDescription = pairedGrid is null
                ? ManagerLocalization.Translate("Drag vertically or use the Up and Down arrow keys to resize the list.")
                : ManagerLocalization.Translate("Drag vertically or use the Up and Down arrow keys to resize both lists."),
            Dock = DockStyle.Top,
            Height = Zoomed(14),
            Margin = Padding.Empty,
            Cursor = Cursors.SizeNS
        };
        _toolTip.SetToolTip(grip, pairedGrid is null ? ManagerLocalization.Translate("Drag up or down to resize the list.")
            : ManagerLocalization.Translate("Drag up or down to resize both lists."));
        var rowHeight = grid.RowTemplate.Height;
        var heightKey = preferenceKey ?? grid.Name;
        var preferredHeight = Math.Clamp(_settings.EquipmentListRows.GetValueOrDefault(heightKey, defaultRows),
            minimumRows, maximumRows) * rowHeight;
        int? dragStart = null;
        var dragPointer = Point.Empty;
        var dragRows = 0;
        var dragScrollStart = 0;
        var canScrollEditor = false;
        var dragUpdate = new System.Windows.Forms.Timer { Interval = 32 };

        void ApplyHeight()
        {
            var pairedHeight = pairedHeightFor?.Invoke(preferredHeight) ?? preferredHeight;
            if (grid.Height == preferredHeight && (pairedGrid is null || pairedGrid.Height == pairedHeight)) return;
            using var trace = WarehouseLayoutProbe.Enabled
                ? WarehouseLayoutProbe.Enter("set equipment list height", $"grid={grid.Name} old={grid.Height} new={preferredHeight} count={grid.RowCount}")
                : null;
            var firstPane = grid.Parent;
            var secondPane = pairedGrid?.Parent;
            layout.SuspendLayout();
            firstPane?.SuspendLayout();
            secondPane?.SuspendLayout();
            try
            {
                grid.Height = preferredHeight;
                if (pairedGrid is not null) pairedGrid.Height = pairedHeight;
            }
            finally
            {
                firstPane?.ResumeLayout(true);
                secondPane?.ResumeLayout(true);
                EditorSection.RunLayoutPass(() => layout.ResumeLayout(true));
            }
        }

        void Resize(int rows)
        {
            var resizedRows = Math.Clamp(rows, minimumRows, maximumRows);
            if (resizedRows * rowHeight == grid.Height) return;
            preferredHeight = resizedRows * rowHeight;
            ApplyHeight();
        }

        void SaveHeight(int previousRows)
        {
            var rows = preferredHeight / rowHeight;
            if (rows == previousRows) return;
            _settings.EquipmentListRows[heightKey] = rows;
            SaveEditorLayoutPreferences();
        }

        void FinishDrag()
        {
            if (dragStart is null) return;
            dragStart = null;
            dragUpdate.Stop();
            grip.Capture = false;
            SaveHeight(dragRows);
        }

        grip.MouseDown += (_, e) =>
        {
            if (e.Button != MouseButtons.Left) return;
            dragPointer = grip.PointToScreen(e.Location);
            dragStart = dragPointer.Y;
            dragRows = grid.Height / rowHeight;
            canScrollEditor = _formHost.AutoScroll && _formHost.Contains(grip);
            dragScrollStart = _formHost.AutoScrollPosition.Y;
            if (WarehouseLayoutProbe.Enabled) WarehouseLayoutProbe.Note($"DRAG START grid={grid.Name} height={grid.Height}");
            grip.Capture = true;
        };
        int RowsAt(Point screenPoint, int start)
        {
            // The same screen position moves down through the list as the editor scrolls.
            var scrolled = canScrollEditor ? dragScrollStart - _formHost.AutoScrollPosition.Y : 0;
            var offset = (screenPoint.Y - start + scrolled) / (double)rowHeight;
            return Math.Clamp(dragRows + (int)Math.Round(offset, MidpointRounding.AwayFromZero),
                minimumRows, maximumRows);
        }

        bool AtEditorBottom(int start)
        {
            if (!canScrollEditor || dragPointer.Y <= start) return false;
            var pointer = _formHost.PointToClient(dragPointer);
            return pointer.X >= 0 && pointer.X < _formHost.ClientSize.Width &&
                pointer.Y >= _formHost.ClientSize.Height - Zoomed(30);
        }

        int GripOverflow()
        {
            var bottom = _formHost.PointToClient(grip.PointToScreen(new Point(0, grip.Height))).Y;
            return Math.Max(0, bottom - _formHost.ClientSize.Height + Zoomed(4));
        }

        bool ScrollEditorDown(int amount)
        {
            if (amount == 0) return false;
            var before = _formHost.AutoScrollPosition;
            _formHost.AutoScrollPosition = new Point(-before.X, -before.Y + amount);
            if (_formHost.AutoScrollPosition == before) return false;
            WeatherScrollHost.SynchronizeParent(_formHost);
            return true;
        }

        dragUpdate.Tick += (_, _) =>
        {
            dragUpdate.Stop();
            if (dragStart is not int start) return;
            Resize(RowsAt(dragPointer, start));
            if (!AtEditorBottom(start)) return;

            var reveal = GripOverflow();
            var step = grid.Height < maximumRows * rowHeight ? Math.Max(Zoomed(14), reveal) : reveal;
            if (!ScrollEditorDown(step)) return;
            Resize(RowsAt(dragPointer, start));
            dragUpdate.Start();
        };
        grip.MouseMove += (_, e) =>
        {
            if (dragStart is not int start) return;
            dragPointer = grip.PointToScreen(e.Location);
            if (RowsAt(dragPointer, start) * rowHeight != grid.Height || AtEditorBottom(start)) dragUpdate.Start();
        };
        grip.MouseUp += (_, e) =>
        {
            if (e.Button != MouseButtons.Left || dragStart is not int start) return;
            dragPointer = grip.PointToScreen(e.Location);
            var rows = RowsAt(dragPointer, start);
            using var trace = WarehouseLayoutProbe.Enabled
                ? WarehouseLayoutProbe.Enter("release equipment grip", $"grid={grid.Name} rows={rows}") : null;
            Resize(rows);
            if (AtEditorBottom(start)) ScrollEditorDown(GripOverflow());
            FinishDrag();
        };
        grip.MouseCaptureChanged += (_, _) =>
        {
            if (!grip.Capture) FinishDrag();
        };
        grip.Disposed += (_, _) => dragUpdate.Dispose();
        grip.PreviewKeyDown += (_, e) => e.IsInputKey = e.KeyCode is Keys.Up or Keys.Down;
        grip.KeyDown += (_, e) =>
        {
            if (e.KeyCode is not (Keys.Up or Keys.Down)) return;
            var previousRows = preferredHeight / rowHeight;
            Resize(previousRows + (e.KeyCode == Keys.Down ? 1 : -1));
            SaveHeight(previousRows);
            e.Handled = true;
        };
        ApplyHeight();
        return grip;
    }

    private sealed class EquipmentListResizeGrip : Control
    {
        internal EquipmentListResizeGrip()
        {
            AccessibleRole = AccessibleRole.Grip;
            TabStop = true;
            SetStyle(ControlStyles.UserPaint | ControlStyles.AllPaintingInWmPaint |
                ControlStyles.OptimizedDoubleBuffer | ControlStyles.ResizeRedraw | ControlStyles.Selectable, true);
        }

        protected override void OnPaint(PaintEventArgs e)
        {
            e.Graphics.Clear(Parent?.BackColor ?? EditorBackground);
            var middle = ClientSize.Height / 2;
            var halfWidth = Math.Min(ClientSize.Width / 2, ClientSize.Height);
            var left = ClientSize.Width / 2 - halfWidth;
            var right = ClientSize.Width / 2 + halfWidth;
            using var pen = new Pen(SystemInformation.HighContrast ? SystemColors.ControlText : HelpTextColor);
            e.Graphics.DrawLine(pen, left, middle - 2, right, middle - 2);
            e.Graphics.DrawLine(pen, left, middle + 2, right, middle + 2);
            if (Focused && InputChrome.KeyboardInputActive)
                ControlPaint.DrawFocusRectangle(e.Graphics, Rectangle.Inflate(ClientRectangle, -1, -1));
        }

        protected override void OnGotFocus(EventArgs e) { base.OnGotFocus(e); Invalidate(); }
        protected override void OnLostFocus(EventArgs e) { base.OnLostFocus(e); Invalidate(); }
    }

    private static void MatchCustomInputHeight(ConfigSearchSurface frame, Button add)
    {
        frame.Height = add.PreferredSize.Height;
        add.SizeChanged += (_, _) => frame.Height = add.Height;
    }

    private PreviewButton MakeWarehouseActionButton(string label, Action? action = null, bool equipmentAction = false)
    {
        var button = new PreviewButton
        {
            Text = label, AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink,
            Padding = new Padding(Zoomed(7), 0, Zoomed(7), 0), Margin = new Padding(0, 0, Zoomed(5), Zoomed(3)),
            MinimumSize = new Size(0, Zoomed(28))
        };
        StyleButton(button);
        if (equipmentAction)
        {
            button.Font = GetConfigSectionFont();
            button.Padding = new Padding(Zoomed(12), Zoomed(3), Zoomed(12), Zoomed(3));
            button.MinimumSize = new Size(0, Zoomed(34));
            button.Size = button.PreferredSize;
        }
        if (action is not null) button.Click += (_, _) => action();
        return button;
    }

    private bool _showModdedWeapons;
    private event Action? WeaponModFilterChanged;

    private void ResetWeaponModFilter() =>
        ShowModdedWeapons(IsEquipmentOptionTrue("AllowMods") && !TryGetEditorLockReason("AllowMods", out _));

    private void ShowModdedWeapons(bool show)
    {
        if (_showModdedWeapons == show) return;
        _showModdedWeapons = show;
        WeaponModFilterChanged?.Invoke();
    }

    private (TableLayoutPanel Row, Action<int, int, bool> Update, Action<Action, Action, Action, Action> Wire)
        MakeWeaponSelectionToolbar(string key, bool showMatchCount = false)
    {
        var selectMatches = MakeWarehouseActionButton(ManagerLocalization.Lookup("Ui.Common.SelectAll0Matches", "0000"));
        selectMatches.Name = "WeaponSelectMatches:" + key;
        var showSelected = MakeWarehouseActionButton(ManagerLocalization.Lookup("Ui.Common.ShowSelected0", "0000"));
        showSelected.Name = "WeaponShowSelected:" + key;
        foreach (var button in new[] { selectMatches, showSelected })
        {
            button.Size = button.GetPreferredSize(Size.Empty);
            button.AutoSize = false;
        }
        var clear = new LinkLabel
        {
            Name = "WeaponClearSelection:" + key, AutoSize = true,
            Text = ManagerLocalization.Lookup("Ui.Common.ClearSelection"), LinkBehavior = LinkBehavior.HoverUnderline,
            Margin = new Padding(Zoomed(4), Zoomed(6), 0, 0)
        };
        var showMods = new WeatherCheckBox
        {
            Name = "WeaponShowMods:" + key, AutoSize = true, Checked = _showModdedWeapons,
            Text = ManagerLocalization.Lookup("Ui.Common.ShowModdedWeapons"),
            Margin = new Padding(Zoomed(8), Zoomed(3), 0, 0)
        };
        var controls = new FlowLayoutPanel
        {
            Dock = DockStyle.Fill, WrapContents = true, Margin = Padding.Empty,
            Controls = { selectMatches, showSelected, clear, showMods }
        };
        var minimumHeight = Zoomed(33);
        var row = new TableLayoutPanel
        {
            Name = "WeaponSelectionToolbar:" + key, Dock = DockStyle.Top,
            Height = minimumHeight, ColumnCount = 1, Margin = Padding.Empty
        };
        row.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        row.RowStyles.Add(new RowStyle(SizeType.Percent, 100));
        row.Controls.Add(controls, 0, 0);
        Label? matchCount = null;
        if (showMatchCount)
        {
            matchCount = new Label
            {
                AutoSize = false, Width = Math.Max(Zoomed(88), TextRenderer.MeasureText(ManagerLocalization.Translate("{0} matches", "0000"), Font).Width),
                Height = Zoomed(22), TextAlign = ContentAlignment.TopRight,
                Margin = new Padding(Zoomed(4), Zoomed(7), 0, 0)
            };
            // Let the count wrap too, so the checkbox has the full width of a narrow Locations card.
            controls.Controls.Add(matchCount);
            controls.Controls.SetChildIndex(matchCount, 2);
        }
        row.SizeChanged += (_, _) => Resize();
        selectMatches.SizeChanged += (_, _) => Resize();
        showSelected.SizeChanged += (_, _) => Resize();
        showMods.SizeChanged += (_, _) => Resize();
        void SyncMods() => showMods.Checked = _showModdedWeapons;
        WeaponModFilterChanged += SyncMods;
        row.Disposed += (_, _) => WeaponModFilterChanged -= SyncMods;
        return (row, Update, Wire);

        void Wire(Action select, Action toggleView, Action clearSelection, Action filterChanged)
        {
            showMods.CheckedChanged += (_, _) =>
            {
                ShowModdedWeapons(showMods.Checked);
                filterChanged();
            };
            selectMatches.Click += (_, _) => select();
            showSelected.Click += (_, _) => toggleView();
            clear.LinkClicked += (_, _) => clearSelection();
        }

        void Resize()
        {
            WarehouseLayoutProbe.Count(WarehouseLayoutProbe.Counter.MatchToolbar);
            if (row.ClientSize.Width == 0) return;
            var height = Math.Max(minimumHeight, controls.GetPreferredSize(new Size(row.ClientSize.Width, 0)).Height);
            if (row.Height != height) row.Height = height;
        }
        void Update(int matches, int selected, bool selectedOnly)
        {
            selectMatches.Enabled = !selectedOnly && matches > 0;
            selectMatches.Text = ManagerLocalization.Lookup("Ui.Common.SelectAll0Matches", matches);
            showSelected.Text = selectedOnly ? ManagerLocalization.Lookup("Ui.Common.ShowMatches")
                : ManagerLocalization.Lookup("Ui.Common.ShowSelected0", selected);
            if (matchCount is not null) matchCount.Text = EquipmentMatchCount(matches);
        }
    }

    private Control MakeEquipmentSearchRow(TextBox search, WheelSafeComboBox? typeFilter, PreviewButton? action = null)
    {
        var searchFrame = new ConfigSearchSurface(search)
        {
            Dock = DockStyle.Fill, Height = Zoomed(34), Margin = new Padding(0, 0, Zoomed(6), 0)
        };
        ApplyConfigInputMetrics(searchFrame);
        searchFrame.ApplyPalette(InputBackground, BorderColor, BrandColor, HelpTextColor, HeaderBackground);
        if (typeFilter is null)
        {
            searchFrame.Dock = DockStyle.Top;
            searchFrame.Margin = new Padding(0, 0, 0, Zoomed(4));
            return searchFrame;
        }

        typeFilter.Anchor = AnchorStyles.Left | AnchorStyles.Right;
        var searchRow = new TableLayoutPanel
        {
            Dock = DockStyle.Top, ColumnCount = action is null ? 2 : 3, Height = Math.Max(searchFrame.Height, typeFilter.Height),
            Margin = new Padding(0, 0, 0, Zoomed(4))
        };
        searchRow.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        searchRow.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, typeFilter.Width));
        searchRow.Controls.Add(searchFrame, 0, 0);
        searchRow.Controls.Add(typeFilter, 1, 0);
        if (action is not null)
        {
            searchRow.Height = Math.Max(searchRow.Height, action.PreferredSize.Height);
            action.Margin = new Padding(Zoomed(6), 0, 0, 0);
            action.Anchor = AnchorStyles.Left;
            searchRow.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
            searchRow.Controls.Add(action, 2, 0);
        }
        return searchRow;
    }

    private static void WireEquipmentChoiceToggle(SmoothDataGridView list, Action<int> toggle, bool checkboxOnly = false)
    {
        list.ToggleEquipmentRow = toggle;
        list.CellClick += (_, e) =>
        {
            if (!checkboxOnly || e.ColumnIndex == 0) toggle(e.RowIndex);
        };
        list.KeyDown += (_, e) =>
        {
            if (e.KeyCode != Keys.Space || list.CurrentCell is null) return;
            e.Handled = e.SuppressKeyPress = true;
            toggle(list.CurrentCell.RowIndex);
        };
    }

    private sealed class WarehouseCard : TableLayoutPanel
    {
        private readonly int _radius;
        private readonly bool _outlined;
        internal bool Shaded { get; }
        internal Control? SectionHeading { get; set; }
        internal Color OutlineColor { get; set; }

        internal WarehouseCard(int radius, bool outlined = true, bool shaded = false)
        {
            _radius = radius;
            _outlined = outlined;
            Shaded = shaded || !outlined;
            Dock = DockStyle.Top;
            AutoSize = true;
            AutoSizeMode = AutoSizeMode.GrowAndShrink;
            ColumnCount = 1;
            Margin = Padding.Empty;
            SetStyle(ControlStyles.OptimizedDoubleBuffer | ControlStyles.ResizeRedraw, true);
        }

        internal void ApplyWarehousePalette()
        {
            var surface = Shaded ? EditorBackground : MainBackground;
            BackColor = surface;
            SetSurface(this, surface);
            Invalidate();

            void SetSurface(Control parent, Color surface)
            {
                foreach (Control child in parent.Controls)
                {
                    switch (child)
                    {
                        case WarehouseCard or ConfigSearchSurface or AiFlightEditor:
                        case Label badge when Equals(badge.Tag, ImportedNewBadgeTag):
                            break;
                        case DataGridView grid:
                            grid.BorderStyle = BorderStyle.None;
                            grid.BackgroundColor = surface;
                            break;
                        case PreviewButton { Name: "ToggleWarehouseSavedRules" or "ToggleWarehouseWeaponLocations" } toggle:
                            toggle.BackColor = surface;
                            break;
                        case LinkLabel link:
                            link.BackColor = surface;
                            if (link.Name == "WarehouseRestrictionLink" ||
                                link.Name.StartsWith("WarehouseRestrictionBack:", StringComparison.Ordinal))
                            {
                                link.LinkColor = link.VisitedLinkColor = HelpTextColor;
                                link.ActiveLinkColor = PrimaryTextColor;
                            }
                            else
                                link.LinkColor = link.ActiveLinkColor = link.VisitedLinkColor = IsDarkPalette()
                                    ? Color.FromArgb(139, 196, 255) : Color.FromArgb(7, 90, 169);
                            break;
                        case Label badge when badge.Name == "WarehouseRestrictionBadge":
                            badge.BackColor = IsDarkPalette() ? Color.FromArgb(0x44, 0x33, 0x21) : UndoBackground;

                            badge.ForeColor = IsDarkPalette() ? Color.FromArgb(0xFF, 0xCF, 0x89) : UndoMutedText;
                            break;
                        case Label warning when warning.Name == "WarehouseRestrictionWarning":
                            warning.BackColor = surface;
                            warning.ForeColor = IsDarkPalette() ? Color.FromArgb(0xFF, 0xCF, 0x89) : UndoMutedText;
                            break;
                        case Label label when label.Name is "WarehouseRuleSummaryDetail" or "WarehousePickerSubheading" or "WarehouseRuleLocations":
                            label.BackColor = surface;
                            label.ForeColor = label.Tag is true ? UndoMutedText : HelpTextColor;
                            break;
                        case WeatherCheckBox filter when filter.Name.StartsWith("WeaponShowMods:", StringComparison.Ordinal):
                            filter.BackColor = surface;
                            break;
                        case CheckBox check when check.Name.StartsWith("WarehouseReviewedWeapon:", StringComparison.Ordinal):
                            check.BackColor = SystemInformation.HighContrast ? SystemColors.Highlight : SelectionBackground;
                            check.ForeColor = SystemInformation.HighContrast ? SystemColors.HighlightText : SelectionText;
                            break;
                        case Label or Panel:
                            var childSurface = ReferenceEquals(child, SectionHeading) || child.Name == "WarehouseRuleHeading"
                                ? EditorBackground : surface;
                            child.BackColor = childSurface;
                            SetSurface(child, childSurface);
                            break;
                    }
                }
            }
        }

        protected override void OnPaint(PaintEventArgs e)
        {
            base.OnPaint(e);
            if (!_outlined || ClientSize.Width < 2 * _radius || ClientSize.Height < 2 * _radius) return;
            using var outline = ConfigSearchSurface.RoundedRectangle(new RectangleF(.5f, .5f, Width - 1, Height - 1), _radius);
            using var pen = new Pen(OutlineColor.IsEmpty ? BorderColor : OutlineColor);
            if (SectionHeading is { } heading)
            {
                // Keep the existing content insets while extending the header fill to the rounded outline.
                var expanded = heading.Margin.Bottom > 0;
                var bottom = expanded ? Math.Min(Height, heading.Bottom + heading.Margin.Bottom / 2) : Height;
                var state = e.Graphics.Save();
                e.Graphics.SetClip(outline, System.Drawing.Drawing2D.CombineMode.Intersect);
                using var fill = new SolidBrush(EditorBackground);
                e.Graphics.FillRectangle(fill, 0, 0, Width, bottom);
                if (expanded) e.Graphics.DrawLine(pen, 1, bottom, Width - 2, bottom);
                e.Graphics.Restore(state);
            }
            e.Graphics.SmoothingMode = System.Drawing.Drawing2D.SmoothingMode.AntiAlias;
            e.Graphics.DrawPath(pen, outline);
        }
    }

    private static string WeaponLabel(string id) =>
        WarehouseWeaponCatalog.Value.Entries.TryGetValue(id, out var entry) ? entry.Label : WarehouseWeaponName(id);

    private static string WarehouseWeaponName(string id) => id switch
    {
        "weapons.missiles.AIM_54" => "AIM-54 Phoenix",
        "weapons.missiles.AIM_54A_Mk47" => "AIM-54A Mk 47",
        "weapons.missiles.AIM_54A_Mk60" => "AIM-54A Mk 60",
        "weapons.missiles.AIM_54C_Mk47" => "AIM-54C Mk 47",
        "weapons.missiles.AIM_54C_Mk60" => "AIM-54C Mk 60",
        _ when id.StartsWith("weapons.", StringComparison.Ordinal) =>
            id[(id.IndexOf('.', "weapons.".Length) + 1)..].Replace('_', ' '),
        _ => id
    };

    private static readonly System.Runtime.CompilerServices.ConditionalWeakTable<DataGridView, EquipmentChecklist>
        EquipmentChecklists = new();

    private LinkLabel RestrictionLink(string text)
    {
        var link = new LinkLabel
        {
            Name = "WarehouseRestrictionLink", Text = text, AutoSize = true, LinkBehavior = LinkBehavior.AlwaysUnderline,
            Font = GetConfigValueFont(.6f), Margin = new Padding(0, Zoomed(4), 0, 0)
        };
        link.LinkClicked += (_, _) => (link.Tag as Action)?.Invoke();
        return link;
    }

    private static bool IsWarehouseRestrictionList(string key) =>
        ConfigStringListTable.IsWeaponRestrictionKey(key);

    private static bool IsWeaponList(string key) =>
        ConfigStringListTable.IsWeaponListKey(key);

    private static bool IsAircraftList(string key) =>
        key.StartsWith("allowedPlanes", StringComparison.Ordinal) || key is "restockAircraft" or "AllowedWW2Planes" or "AllowedWW2RedPlanes";

    private static bool IsEquipmentList(string key) => IsWeaponList(key) || IsAircraftList(key);

    private readonly Dictionary<string, (string Text, int TypeIndex)> _restrictionFilters = new(StringComparer.Ordinal);

    private Control BuildEquipmentChecklist(ConfigStringListTable table, string categoryName)
    {
        GuiMetadataEntry? metadata = null;
        _document?.Metadata.Entries.TryGetValue(table.Key, out metadata);
        var title = metadata?.Label ?? table.GuiLabel ?? GetConfiguredGroupLabel(table.Key);
        var helpText = !string.IsNullOrWhiteSpace(metadata?.Help) ? metadata.Help : table.Description;
        var weapons = IsWeaponList(table.Key);
        var caps = table.Key == CapsTableKey;
        var inAircraftWeapons = categoryName.Equals(WarehouseWeaponCategory, StringComparison.OrdinalIgnoreCase);
        var rememberFilter = inAircraftWeapons && IsWarehouseRestrictionList(table.Key);
        var savedFilter = rememberFilter ? _restrictionFilters.GetValueOrDefault(table.Key) : default;
        var inlineWeaponActions = inAircraftWeapons && weapons;
        var group = new WarehouseCard(Zoomed(5), outlined: false);
        group.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        void AddRow(Control control)
        {
            var row = group.RowCount++;
            group.RowStyles.Add(new RowStyle(SizeType.AutoSize));
            group.Controls.Add(control, 0, row);
        }

        var header = new FlowLayoutPanel
        {
            Dock = DockStyle.Top, AutoSize = true, Margin = Padding.Empty, Padding = GetTableHeaderPadding()
        };
        header.Controls.Add(new Label { Text = _localization.ConfigText(table.Key, "Label", title), AutoSize = true, Margin = GetTableHeaderLabelMargin() });
        if (!string.IsNullOrWhiteSpace(helpText)) header.Controls.Add(MakeHelpButton(title, helpText, table.Key));
        AddRow(header);
        ConfigureTableHeaderSizing(group, header);

        StringListRequirementBinding? binding = null;
        var activeLabel = table.GuiActiveLabel is { } guiLabel ? ManagerLocalization.Translate(guiLabel)
            : weapons ? ManagerLocalization.Translate("Saved rules") : ManagerLocalization.Translate("Allowed aircraft");
        var availableLabel = weapons ? ManagerLocalization.Translate("Available weapons") : ManagerLocalization.Translate("Available aircraft");
        var activeCount = MakeCount("EquipmentActiveCount:");
        var count = MakeCount("EquipmentMatchCount:");
        Func<DataGridView, int, string?>? weaponId = weapons ? (list, row) => GetBucketItem(list, row)?.Value : null;
        var active = MakeEquipmentChoiceGrid("EquipmentActive:" + table.Key, activeLabel, StatusText,
            virtualMode: true, dcsId: weaponId, pendingStatus: PendingStatus);
        var grid = MakeEquipmentChoiceGrid("EquipmentChoices:" + table.Key, availableLabel, StatusText,
            virtualMode: true, dcsId: weaponId, pendingStatus: PendingStatus);
        var checklist = new EquipmentChecklist(active, grid, weapons, activeCount, count);
        if (weapons)
        {
            WarehouseWeaponCatalogChanged += checklist.RefreshCatalog;
            group.Disposed += (_, _) => WarehouseWeaponCatalogChanged -= checklist.RefreshCatalog;
        }
        EquipmentChecklists.Add(active, checklist);
        EquipmentChecklists.Add(grid, checklist);
        grid.RowPostPaint += PaintOptionsRowMarker;

        var searchInput = new ConfigSearchSurface.CueTextBox
        {
            Name = "EquipmentSearch:" + table.Key,
            AccessibleName = weapons ? ManagerLocalization.Translate("Search weapons") : ManagerLocalization.Translate("Search aircraft"),
            CueText = weapons ? ManagerLocalization.Translate("Search by weapon, aircraft, or DCS ID")
                : ManagerLocalization.Translate("Search by aircraft name or DCS ID"),
            Text = savedFilter.Text ?? string.Empty
        };
        var typeFilter = weapons ? MakeEquipmentWeaponTypeFilter("EquipmentType:" + table.Key) : null;
        if (typeFilter is not null && savedFilter.Text is not null) typeFilter.SelectedIndex = savedFilter.TypeIndex;

        var customId = new ConfigSearchSurface.CueTextBox
        {
            Name = "EquipmentCustomId:" + table.Key,
            AccessibleName = weapons ? ManagerLocalization.Translate("Custom DCS weapon ID") : ManagerLocalization.Translate("Custom DCS aircraft ID"),
            CueText = weapons ? ManagerLocalization.Translate("Exact DCS weapon ID") : ManagerLocalization.Translate("Exact DCS aircraft ID")
        };
        var customFrame = new ConfigSearchSurface(customId, isSearch: false)
        {
            Width = Zoomed(230), Height = Zoomed(34), Margin = new Padding(0, 0, Zoomed(5), 0)
        };
        ApplyConfigInputMetrics(customFrame);
        var custom = new FlowLayoutPanel { Dock = DockStyle.Top, AutoSize = true, Margin = Padding.Empty };
        var addCustom = MakeWarehouseActionButton(weapons ? ManagerLocalization.Translate("+ Add custom weapon")
            : ManagerLocalization.Translate("+ Add custom aircraft"), () =>
        {
            custom.Visible = !custom.Visible;
            if (custom.Visible) customId.Focus();
        }, equipmentAction: inAircraftWeapons);
        var add = MakeWarehouseActionButton(ManagerLocalization.Translate("Add"), AddCustom, equipmentAction: inAircraftWeapons);
        add.MinimumSize = new Size(add.MinimumSize.Width, Math.Max(add.MinimumSize.Height, customFrame.Height));
        if (inAircraftWeapons) MatchCustomInputHeight(customFrame, add);
        custom.Controls.Add(customFrame);
        custom.Controls.Add(add);
        DataGridView selectedGrid = grid;
        var remove = MakeWarehouseActionButton(ManagerLocalization.Translate("Remove entry…"), () => RemoveStringListItemRow(table, active, grid, selectedGrid),
            equipmentAction: inAircraftWeapons);
        remove.Enabled = false;
        var actions = new FlowLayoutPanel
        {
            Name = "EquipmentActions:" + table.Key, Dock = DockStyle.Top, AutoSize = true, Margin = Padding.Empty,
            Controls = { addCustom, remove }
        };
        var searchRow = MakeEquipmentSearchRow(searchInput, typeFilter, inlineWeaponActions ? addCustom : null);
        searchRow.Margin = new Padding(0, Zoomed(6), 0, Zoomed(8));
        if (!inlineWeaponActions)
        {
            AddRow(actions);
            AddRow(custom);
        }
        custom.Visible = false;

        AddRow(searchRow);
        if (inlineWeaponActions) AddRow(custom);
        PreviewButton? applyRules = null;
        if (weapons)
        {
            var (toolbar, update, wire) = MakeWeaponSelectionToolbar(table.Key);
            wire(checklist.SelectAllMatches, checklist.ToggleSelectedView, checklist.ClearWeaponSelection,
                () => Filter(remember: false));
            var apply = MakeWarehouseActionButton(ManagerLocalization.Lookup("Ui.Common.ApplyRules"), ApplySelectedWeapons,
                equipmentAction: inAircraftWeapons);
            apply.Name = "WeaponApplySelection:" + table.Key;
            apply.Enabled = false;
            apply.Anchor = AnchorStyles.Right;
            applyRules = apply;
            checklist.WeaponSelectionChanged += (matches, selected, selectedOnly) =>
            {
                update(matches, selected, selectedOnly);
                apply.Enabled = selected > 0;
            };
            AddRow(toolbar);
        }

        var lists = new TableLayoutPanel
        {
            Dock = DockStyle.Top, AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink,
            ColumnCount = 2, RowCount = 1, Margin = Padding.Empty
        };
        var availableShare = inAircraftWeapons ? 50 : 54;
        lists.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, availableShare));
        lists.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100 - availableShare));
        lists.RowStyles.Add(new RowStyle(SizeType.AutoSize));
        var (availablePane, availableHeader) = MakeListPane(availableLabel, count, grid);
        var (activePane, activeHeader) = MakeListPane(activeLabel, activeCount, active);
        availableHeader.MinimumSize = activeHeader.MinimumSize;
        availablePane.Margin = new Padding(0, 0, Zoomed(EquipmentPaneHalfGap), 0);
        activePane.Margin = new Padding(Zoomed(EquipmentPaneHalfGap), 0, 0, 0);
        lists.Controls.Add(availablePane, 0, 0);
        lists.Controls.Add(activePane, 1, 0);
        lists.Paint += (_, e) =>
        {
            var gapWidth = activePane.Left - availablePane.Right;
            if (gapWidth <= 0) return;
            using var fill = new SolidBrush(MainBackground);
            e.Graphics.FillRectangle(fill, availablePane.Right, 0, gapWidth, lists.ClientSize.Height);
        };
        AddRow(lists);
        var defaultRows = inAircraftWeapons ? AircraftWeaponsDefaultRows : EquipmentDefaultRows;
        // Caps moved from Logistics / Warehouse and starts with the new category's default height.
        var preferenceKey = inAircraftWeapons && table.Key == "WarehouseWeaponCaps"
            ? WarehouseWeaponCategory + ":" + grid.Name
            : null;
        AddRow(MakeEquipmentListResizeGrip(grid, active, lists, defaultRows, preferenceKey: preferenceKey));
        if (applyRules is not null)
        {
            var footer = new TableLayoutPanel
            {
                Dock = DockStyle.Top, AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink,
                ColumnCount = 2, RowCount = 1, Margin = Padding.Empty
            };
            footer.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
            footer.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
            if (inlineWeaponActions) footer.Controls.Add(actions, 0, 0);
            footer.Controls.Add(applyRules, 1, 0);
            AddRow(footer);
        }

        if (table.RequiredValueRules.Count > 0)
        {
            var reasons = new FlowLayoutPanel
            {
                Name = "RequiredValueReasons:" + table.Key, Dock = DockStyle.Top, AutoSize = true,
                FlowDirection = FlowDirection.TopDown, WrapContents = false, Margin = new Padding(0, Zoomed(6), 0, 0)
            };
            binding = new StringListRequirementBinding(table, active, grid, null, remove, reasons);
            group.Tag = availablePane.Tag = activePane.Tag = binding;
            AddRow(reasons);
        }

        foreach (var choiceGrid in new[] { active, grid })
        {
            choiceGrid.Enter += (_, _) =>
            {
                selectedGrid = choiceGrid;
                UpdateSelection();
            };
            choiceGrid.CurrentCellChanged += (_, _) =>
            {
                if (ReferenceEquals(selectedGrid, choiceGrid)) UpdateSelection();
            };
        }

        searchInput.TextChanged += (_, _) => Filter();
        searchInput.KeyDown += (_, e) =>
        {
            if (e.Control || e.Alt || e.KeyCode is not (Keys.Up or Keys.Down or Keys.Enter)) return;
            e.Handled = e.SuppressKeyPress = true;
            checklist.StepHit(e.KeyCode == Keys.Up || e.Shift ? -1 : 1);
        };
        if (typeFilter is not null) typeFilter.SelectedIndexChanged += (_, _) => Filter();
        customId.KeyDown += (_, e) =>
        {
            if (e.KeyCode != Keys.Enter) return;
            e.Handled = e.SuppressKeyPress = true;
            AddCustom();
        };
        WireEquipmentChoiceToggle(active, row =>
        {
            if (checklist.ItemAt(active, row) is null) return;
            active.CurrentCell = active.Rows[row].Cells[0];
            DeactivateStringListItemRow(table, active, grid, selectMovedItem: false);
        }, checkboxOnly: true);
        if (weapons) WireEquipmentChoiceToggle(grid, checklist.ToggleWeaponSelection);
        else WireEquipmentChoiceToggle(grid, row =>
        {
            if (checklist.ItemAt(grid, row) is null) return;
            grid.CurrentCell = grid.Rows[row].Cells[0];
            ActivateStringListItemRow(table, active, grid, selectMovedItem: false);
        }, checkboxOnly: true);

        BindManagedStringListRefresh(table, group, values => RefreshStringListGrids(active, grid, table, values));
        if (weapons || savedFilter.Text is not null) Filter(remember: false);
        RefreshStringListGrids(active, grid, table);
        return group;

        Label MakeCount(string name) => new()
        {
            Name = name + table.Key, AutoSize = !inAircraftWeapons, Anchor = AnchorStyles.Right, Margin = Padding.Empty,
            Size = inAircraftWeapons
                ? TextRenderer.MeasureText(name == "EquipmentMatchCount:" ? ManagerLocalization.Translate("{0} matches", "0000000000") : "0000000000", Font)
                : Size.Empty,
            TextAlign = inAircraftWeapons ? ContentAlignment.MiddleRight : ContentAlignment.TopLeft
        };

        (WarehouseCard Pane, TableLayoutPanel Header) MakeListPane(string label, Label itemCount, DataGridView choices)
        {
            var pane = new WarehouseCard(Zoomed(4), shaded: true)
            {
                Dock = DockStyle.Fill, Padding = new Padding(1), RowCount = 2
            };
            pane.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
            for (var row = 0; row < pane.RowCount; row++) pane.RowStyles.Add(new RowStyle(SizeType.AutoSize));

            var caption = new TableLayoutPanel
            {
                Dock = DockStyle.Top, AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink,
                ColumnCount = 2, RowCount = 1, Margin = Padding.Empty,
                Padding = new Padding(Zoomed(7), Zoomed(4), Zoomed(7), Zoomed(4))
            };
            caption.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
            caption.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
            caption.Controls.Add(new Label
            {
                Text = label, AutoSize = true, Anchor = AnchorStyles.Left,
                Font = GetConfigValueFont(.6f, FontStyle.Bold), Margin = new Padding(0, 0, Zoomed(5), 0)
            }, 0, 0);
            if (ReferenceEquals(choices, active))
            {
                itemCount.AutoSize = true;
                var nav = new FlowLayoutPanel { AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink,
                    Anchor = AnchorStyles.Right, WrapContents = false, Margin = Padding.Empty };
                nav.Controls.Add(itemCount);
                var previous = Arrow("↑", "Up", -1);
                var next = Arrow("↓", "Down", 1);
                // Hiding the arrows after an uncheck must not move the next row under the pointer.
                caption.MinimumSize = new Size(0, caption.Padding.Vertical + Math.Max(previous.PreferredSize.Height, next.PreferredSize.Height));
                checklist.NavigationChanged += show => previous.Visible = next.Visible = show;
                caption.Controls.Add(nav, 1, 0);

                PreviewButton Arrow(string symbol, string direction, int step)
                {
                    var button = MakeWarehouseActionButton(symbol, () => checklist.StepHit(step));
                    button.Name = "EquipmentMatch" + direction + ":" + table.Key;
                    button.AccessibleName = label + " · " + ManagerLocalization.Translate(direction);
                    button.Margin = new Padding(Zoomed(4), 0, 0, 0);
                    button.Padding = Padding.Empty;
                    button.MinimumSize = new Size(Zoomed(24), Zoomed(22));
                    button.Visible = false;
                    nav.Controls.Add(button);
                    return button;
                }
            }
            else caption.Controls.Add(itemCount, 1, 0);
            pane.Controls.Add(caption, 0, 0);
            pane.Controls.Add(choices, 0, 1);
            return (pane, caption);
        }

        void UpdateSelection()
        {
            if (binding is not null) ShowRequiredValueReasons(binding, selectedGrid);
            else if (GetBucketItem(selectedGrid, selectedGrid.CurrentCellAddress.Y) is { } item)
                remove.Enabled = !item.Suggested && (item.Item is not null || !weapons || !WarehouseWeaponCatalog.Value.Entries.ContainsKey(item.Value));
            else remove.Enabled = false;
        }

        void Filter(bool remember = true)
        {
            var text = searchInput.Text;
            var typeIndex = typeFilter?.SelectedIndex ?? 0;
            if (remember && rememberFilter)
            {
                if (text.Length == 0 && typeIndex == 0) _restrictionFilters.Remove(table.Key);
                else _restrictionFilters[table.Key] = (text, typeIndex);
            }
            checklist.Filter(new EquipmentSearchQuery(text, typeFilter is null ? null : WarehouseWeaponTypes[typeIndex].Prefix,
                hideMods: weapons && !_showModdedWeapons));
        }

        void AddCustom()
        {
            var value = customId.Text.Trim();
            if (value.Length == 0) return;
            if (!weapons)
            {
                value = table.Items.FirstOrDefault(item => item.Value.Equals(value, StringComparison.OrdinalIgnoreCase))?.Value
                    ?? checklist.FindAircraftId(value) ?? value;
            }
            if (!table.Items.Any(item => item.Value.Equals(value, StringComparison.Ordinal)))
                AddStringListItemRow(table, active, grid, value);
            if (!table.Items.Any(item => item.Value.Equals(value, StringComparison.Ordinal))) return;

            SelectBucketRowByValue(active, value);
            customId.Clear();
            custom.Visible = false;
            addCustom.Focus();
        }

        void ApplySelectedWeapons()
        {
            if (_document is not { } document) return;
            var matches = checklist.GetSelectedWeapons();
            if (matches.Length == 0) return;
            var dialogTitle = caps ? ManagerLocalization.Translate("Inventory caps") : _localization.ConfigText(table.Key, "Label", title);
            var confirmationKey = caps ? "Ui.InventoryCaps.ConfirmAllWeapons" : "Ui.WeaponRestrictions.ConfirmAllWeapons";
            if (checklist.AllAvailableWeaponsSelected && MessageBox.Show(this,
                    ManagerLocalization.Lookup(confirmationKey, matches.Length), dialogTitle,
                    MessageBoxButtons.YesNo, MessageBoxIcon.Question, MessageBoxDefaultButton.Button2) != DialogResult.Yes)
                return;

            try
            {
                var values = Array.ConvertAll(matches, item => item.Value);
                var restore = document.ActivateStringListBatch(table, values, _stringListCatalog.GetValues(document, table.Key));
                var newValues = matches.Where(item => item.IsNew).Select(item => item.Value).ToArray();
                var undoKey = caps ? "Ui.Undo.CapWeaponMatches" : "Ui.Undo.RestrictWeaponMatches";
                SetUndoAction(UndoDescription(undoKey, values.Length), () =>
                {
                    restore();
                    UpdateNewMarkers(restoring: true);
                }, RefreshWeaponLists, () =>
                {
                    var required = document.ResolveRequiredValues(table);
                    foreach (var value in values)
                        if (required.IsRequired(value)) return required.RemovalMessage(value);
                    return null;
                });
                UpdateNewMarkers(restoring: false);
                RefreshWeaponLists();
                SetChangedStatus();

                void UpdateNewMarkers(bool restoring)
                {
                    if (_pendingNewItemSession is not { } session) return;
                    var changed = false;
                    foreach (var value in newValues)
                        changed |= restoring ? session.Restore(table.Key, value) : session.Resolve(table.Key, value);
                    if (!changed) return;
                    RefreshNewCategoryVisibility(categoryName, GetDesignerItems(categoryName, includeTableRows: false));
                    _categoryList.Invalidate();
                }

                void RefreshWeaponLists()
                {
                    if (!grid.IsDisposed)
                    {
                        RefreshStringListGrids(active, grid, table);
                        return;
                    }
                    if (_categoryPanelCache.GetValueOrDefault(categoryName) is { } panel &&
                        panel.Controls.Find(active.Name, searchAllChildren: true).FirstOrDefault() is DataGridView currentActive &&
                        panel.Controls.Find(grid.Name, searchAllChildren: true).FirstOrDefault() is DataGridView currentAvailable)
                        RefreshStringListGrids(currentActive, currentAvailable, table);
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show(this, ex.Message, dialogTitle, MessageBoxButtons.OK, MessageBoxIcon.Warning);
            }
        }

        string? StatusText(DataGridView choiceGrid, int row)
        {
            if (GetBucketItem(choiceGrid, row) is not { } item) return null;
            return binding?.Facts.IsRequired(item.Value) == true
                ? AutomaticAircraftHighlights(table)?.ContainsKey(item.Value) == true ? "Activated for AI" : "Used by AI"
                : item.IsNew ? "New" : null;
        }

        string? PendingStatus(DataGridView choiceGrid, int row)
        {
            if (GetBucketItem(choiceGrid, row) is not { } item ||
                _document?.WasStringListValueActive(table.Key, item.Value) is not bool wasActive || wasActive == item.IsActive)
                return null;
            return item.IsActive ? "ADDED" : "REMOVED";
        }
    }

    private WheelSafeComboBox MakeEquipmentWeaponTypeFilter(string name)
    {
        var type = new WheelSafeComboBox
        {
            Name = name, AccessibleName = ManagerLocalization.Translate("Weapon type"),
            Width = Zoomed(150), Margin = Padding.Empty, DropDownStyle = ComboBoxStyle.DropDownList
        };
        StyleConfigDropdown(type);
        type.Items.AddRange(WarehouseWeaponTypes.Select(item => (object)item.Label()).ToArray());
        type.SelectedIndex = 0;
        return type;
    }

    private static StringListBucketItem? GetBucketItem(DataGridView grid, int index)
    {
        if ((uint)index >= (uint)grid.RowCount) return null;
        return EquipmentChecklists.TryGetValue(grid, out var checklist)
            ? checklist.ItemAt(grid, index)
            : grid.Rows[index].Tag as StringListBucketItem;
    }

    private sealed class EquipmentChecklist
    {
        private readonly SmoothDataGridView _active;
        private readonly SmoothDataGridView _grid;
        private readonly bool _weapons;
        private readonly Label _activeCount;
        private readonly Label _count;
        private EquipmentSearch<StringListBucketItem>? _index;
        private Dictionary<string, StringListBucketItem>? _configuredWeapons;
        private StringListBucketItem[] _availableCustomWeapons = [];
        private EquipmentSearch<StringListBucketItem>? _customWeaponIndex;
        private StringListBucketItem[] _visible = [];
        private EquipmentSearchQuery _query = new("", null);
        private StringListBucketItem[] _selected = [];
        private StringListBucketItem[] _activeRows = [];
        private EquipmentSearch<int>? _activeIndex;
        private int[] _hits = [];
        private int _hit;
        private (int Active, int Available)? _savedScroll;
        internal event Action<bool>? NavigationChanged;
        private readonly HashSet<string>? _weaponDraft;
        private StringListBucketItem[] _weaponMatches = [];
        private bool _showSelectedWeapons;
        internal event Action<int, int, bool>? WeaponSelectionChanged;

        internal bool AllAvailableWeaponsSelected
        {
            get
            {
                var count = _weaponDraft!.Count;
                if (_query.HideMods && _query.IsEmpty && _weaponMatches.Length > 0 &&
                    count >= _weaponMatches.Length && _weaponMatches.All(item => _weaponDraft.Contains(item.Value)))
                    return true;
                var catalog = WarehouseWeaponCatalog.Value.Entries;
                return count >= catalog.Count - _selected.Length &&
                    count == catalog.Count + _availableCustomWeapons.Length - _selected.Count(item => catalog.ContainsKey(item.Value));
            }
        }

        internal EquipmentChecklist(SmoothDataGridView active, SmoothDataGridView grid, bool weapons, Label activeCount,
            Label count)
        {
            _active = active;
            _grid = grid;
            _weapons = weapons;
            if (weapons) _weaponDraft = new(StringComparer.Ordinal);
            active.VisibleChanged += (_, _) => { if (active.Visible) RevealHit(); };
            _activeCount = activeCount;
            _count = count;
            active.CellValueNeeded += SupplyCellValue;
            grid.CellValueNeeded += SupplyCellValue;
        }

        private void SupplyCellValue(object? sender, DataGridViewCellValueEventArgs e)
        {
            var grid = (DataGridView)sender!;
            if (ItemAt(grid, e.RowIndex) is { } item)
                e.Value = e.ColumnIndex == 0
                    ? item.IsActive || (ReferenceEquals(grid, _grid) && _weaponDraft?.Contains(item.Value) == true)
                    : _weapons ? WeaponLabel(item.Value) : item.Value;
        }

        internal StringListBucketItem? ItemAt(DataGridView grid, int index)
        {
            var rows = ReferenceEquals(grid, _active) ? _activeRows : _visible;
            return (uint)index < (uint)rows.Length ? rows[index] : null;
        }

        internal void SelectAllMatches()
        {
            _weaponDraft!.UnionWith(_weaponMatches.Select(item => item.Value));
            _grid.Invalidate();
            NotifyWeaponSelection();
        }

        internal void ToggleSelectedView()
        {
            _showSelectedWeapons = !_showSelectedWeapons;
            ShowWeaponRows();
        }

        internal void ClearWeaponSelection()
        {
            _weaponDraft!.Clear();
            _showSelectedWeapons = false;
            ShowWeaponRows(repaint: true);
        }

        internal void ToggleWeaponSelection(int row)
        {
            if (ItemAt(_grid, row) is not { } item) return;
            if (!_weaponDraft!.Remove(item.Value)) _weaponDraft.Add(item.Value);
            if (_showSelectedWeapons) ShowWeaponRows(preserveScroll: true);
            else
            {
                _grid.InvalidateRow(row);
                NotifyWeaponSelection();
            }
        }

        internal StringListBucketItem[] GetSelectedWeapons() => _weaponDraft!.Order(StringComparer.Ordinal)
            .Select(id => _configuredWeapons!.GetValueOrDefault(id) ?? new StringListBucketItem(id, null, false, true, false))
            .ToArray();

        private void ShowWeaponRows(bool repaint = false, bool preserveScroll = false)
        {
            if (!UpdateGrid(_grid, ref _visible, _showSelectedWeapons ? GetSelectedWeapons() : _weaponMatches, preserveScroll) && repaint)
                _grid.Invalidate();
            NotifyWeaponSelection();
        }

        private void NotifyWeaponSelection() =>
            WeaponSelectionChanged?.Invoke(_weaponMatches.Length, _weaponDraft!.Count, _showSelectedWeapons);

        internal void RefreshCatalog()
        {
            if (_configuredWeapons is not { } configured) return;
            SetItems(configured.Values);
            _grid.Invalidate();
        }

        internal void SetItems(IEnumerable<StringListBucketItem> items)
        {
            var configured = new Dictionary<string, StringListBucketItem>(StringComparer.Ordinal);
            foreach (var item in items) configured.TryAdd(item.Value, item);
            var ids = configured.Keys.OrderBy(id => _weapons ? WeaponLabel(id) : id, StringComparer.OrdinalIgnoreCase)
                .ThenBy(id => id, StringComparer.Ordinal);
            var sorted = ids.Select(id => configured[id]).ToArray();
            var selected = sorted.Where(item => item.IsActive).ToArray();
            if (_weapons)
            {
                _configuredWeapons = configured;
                var snapshot = WarehouseWeaponCatalog.Value;
                _index = snapshot.Index.Value;
                var catalog = snapshot.Entries;
                if (_weaponDraft!.Count > 0 &&
                    _weaponDraft.RemoveWhere(id => configured.TryGetValue(id, out var item) ? item.IsActive : !catalog.ContainsKey(id)) > 0 &&
                    _weaponDraft.Count == 0)
                    _showSelectedWeapons = false;
                var custom = sorted.Where(item => !item.IsActive && !catalog.ContainsKey(item.Value)).ToArray();
                if (!_availableCustomWeapons.AsSpan().SequenceEqual(custom))
                {
                    _availableCustomWeapons = custom;
                    _customWeaponIndex = custom.Length == 0 ? null :
                        new EquipmentSearch<StringListBucketItem>(custom, item => item.Value, weapons: true);
                }
            }
            else
            {
                _index = new EquipmentSearch<StringListBucketItem>(sorted.Where(item => !item.IsActive), item => item.Value, weapons: false);
            }
            var currentMatch = _hits.Length == 0 ? null : _selected[_hits[_hit]].Value;
            _selected = selected;
            _activeIndex = new EquipmentSearch<int>(Enumerable.Range(0, selected.Length),
                row => selected[row].Value, _weapons);
            RefreshRows(queryChanged: false, currentMatch);
        }

        internal string? FindAircraftId(string id) =>
            _index?.Filter(new EquipmentSearchQuery("", null))
                .FirstOrDefault(item => item.Value.Equals(id, StringComparison.OrdinalIgnoreCase))?.Value;

        internal void Filter(EquipmentSearchQuery query)
        {
            if (_query == query)
            {
                if (_showSelectedWeapons) ToggleSelectedView();
                return;
            }
            _query = query;
            _showSelectedWeapons = false;
            RefreshRows(queryChanged: true);
        }

        private void RefreshRows(bool queryChanged, string? currentMatch = null)
        {
            if (_index is null) return;
            if (!_query.IsEmpty) _savedScroll ??= (GetFirstDisplayedRowIndex(_active), GetFirstDisplayedRowIndex(_grid));
            var visible = _index.Filter(_query);
            if (_configuredWeapons is { } configured)
            {
                var matches = new List<StringListBucketItem>(visible.Length);
                foreach (var match in visible)
                {
                    var item = configured.GetValueOrDefault(match.Value) ?? match;
                    if (!item.IsActive) matches.Add(item);
                }
                if (_customWeaponIndex is not null) matches.AddRange(_customWeaponIndex.Filter(_query));
                visible = matches.ToArray();
                _weaponMatches = visible;
                ShowWeaponRows(preserveScroll: !queryChanged);
            }
            else UpdateGrid(_grid, ref _visible, visible, preserveScroll: !queryChanged);
            if (queryChanged && !_query.IsEmpty) RestoreFirstDisplayedRowIndex(_grid, 0);

            var previous = _hits.Length == 0 ? -1 : _hits[_hit];
            var filtered = _activeIndex!.Filter(_query);
            _hits = _query.IsEmpty ? [] : filtered;
            if (currentMatch is null)
                _hit = Math.Max(0, Array.BinarySearch(_hits, previous));
            else
            {
                // A toggle can move the same match to a different row, or remove it.
                var index = Array.FindIndex(_hits, row => _selected[row].Value == currentMatch);
                _hit = index >= 0 ? index : Math.Max(0, Math.Min(_hit, _hits.Length - 1));
            }
            // Hits index the full selection. The grid and its input handlers use visible rows.
            UpdateGrid(_active, ref _activeRows, filtered.Length == _selected.Length ? _selected : Array.ConvertAll(filtered, row => _selected[row]),
                preserveScroll: !queryChanged);
            ShowActiveMatches(reveal: queryChanged);
            if (_query.IsEmpty && _savedScroll is { } scroll)
            {
                RestoreFirstDisplayedRowIndex(_active, scroll.Active);
                RestoreFirstDisplayedRowIndex(_grid, scroll.Available);
                _savedScroll = null;
            }
            _count.Text = visible.Length > 0 ? EquipmentMatchCount(visible.Length)
                : _hits.Length > 0 ? "→ " + EquipmentMatchCount(_hits.Length) : ManagerLocalization.Translate("No matches");
        }

        internal bool IsActiveHit(DataGridView grid, int row) => ReferenceEquals(grid, _active) && (uint)row < (uint)_hits.Length;
        internal bool IsCurrentHit(int row) => _hits.Length > 0 && _hit == row;

        internal void StepHit(int delta)
        {
            if (_hits.Length == 0) return;
            _hit = (_hit + delta + _hits.Length) % _hits.Length;
            ShowActiveMatches(reveal: true);
        }

        private void ShowActiveMatches(bool reveal)
        {
            var count = _hits.Length;
            _activeCount.Text = _query.IsEmpty
                ? (_activeRows.Length == _selected.Length ? _selected.Length.ToString() : $"{_activeRows.Length} / {_selected.Length}")
                : _selected.Length + " · " + (count > 1 ? $"{_hit + 1} / {count}" : EquipmentMatchCount(count));
            NavigationChanged?.Invoke(count > 1);
            if (reveal) RevealHit();
            _active.Invalidate();
        }

        private void RevealHit()
        {
            if (_hits.Length == 0 || !_active.IsHandleCreated || !_active.Visible) return;
            var first = GetFirstDisplayedRowIndex(_active);
            var shown = _active.DisplayedRowCount(false);
            var row = _hit;
            if (row < first || row >= first + shown)
                RestoreFirstDisplayedRowIndex(_active, Math.Max(0, row - shown / 2));
        }

        private static bool UpdateGrid(SmoothDataGridView grid, ref StringListBucketItem[] current, StringListBucketItem[] rows,
            bool preserveScroll = true)
        {
            if (current.AsSpan().SequenceEqual(rows)) return false;
            var first = preserveScroll ? GetFirstDisplayedRowIndex(grid) : -1;
            // Keep the first visible item in place when the other list inserts a row above it.
            if (first > 0 && first < current.Length && (first >= rows.Length || rows[first].Value != current[first].Value))
            {
                var anchor = current[first].Value;
                var moved = Array.FindIndex(rows, item => item.Value == anchor);
                if (moved >= 0) first = moved;
            }
            grid.ClearCellHover();
            var index = grid.CurrentCellAddress.Y;
            // Re-selecting a scrolled-away cell forces WinForms to jump to it during the refresh.
            var selected = (uint)index < (uint)current.Length && (!preserveScroll || grid.CurrentCell!.Displayed)
                ? current[index].Value : null;
            if (index >= 0) grid.CurrentCell = null;
            current = rows;
            if (grid.RowCount != rows.Length) grid.RowCount = rows.Length;
            if (grid.CurrentCellAddress.Y >= 0) grid.CurrentCell = null;
            if (selected is not null) SelectBucketRowByValue(grid, selected);
            if (first >= 0 && GetFirstDisplayedRowIndex(grid) != first) RestoreFirstDisplayedRowIndex(grid, first);
            grid.Invalidate();
            return true;
        }
    }

    private readonly record struct EquipmentSearchQuery
    {
        internal EquipmentSearchQuery(string text, string? prefix, bool hideMods = false)
        {
            HideMods = hideMods;
            Term = text.Trim();
            Normalized = NormalizeEquipmentSearch(Term);
            Prefix = prefix;
            var split = Term.LastIndexOf(' ');
            Family = StoreFamily(Term[(split + 1)..]);
            if (Family is not null)
                Qualifier = split < 0 ? "" : NormalizeEquipmentSearch(Term[..split]);
            else if (split > 0)
            {
                var first = Term.IndexOf(' ');
                Family = StoreFamily(Term[..first]);
                if (Family is not null) Qualifier = NormalizeEquipmentSearch(Term[(first + 1)..]);
            }
        }

        internal static string? StoreFamily(string word) => word.ToUpperInvariant() switch
        {
            "ROCKET" or "ROCKETS" => "weapons.nurs.",
            "MISSILE" or "MISSILES" => "weapons.missiles.",
            "BOMB" or "BOMBS" => "weapons.bombs.",
            "TANK" or "TANKS" or "FUELTANK" or "FUELTANKS" or "DROPTANK" or "DROPTANKS" => "weapons.droptanks.",
            "CONTAINER" or "CONTAINERS" => "weapons.containers.",
            "GUNMOUNT" or "GUNMOUNTS" => "weapons.gunmounts.",
            "SHELL" or "SHELLS" => "weapons.shells.",
            "TORPEDO" or "TORPEDOES" => "weapons.torpedoes.",
            "ADAPTER" or "ADAPTERS" or "RACK" or "RACKS" => "weapons.adapters.",
            _ => null
        };

        internal string Term { get; }
        internal string Normalized { get; }
        internal string? Prefix { get; }
        internal string? Family { get; }
        internal string? Qualifier { get; }
        internal bool HideMods { get; }
        internal bool IsEmpty => Term.Length == 0 && Prefix is null;
    }

    private sealed class EquipmentSearch<T>
    {
        private readonly record struct IndexedItem(T Item, string Id, EquipmentSearchEntry Entry, bool IsMod);

        private readonly T[] _items;
        private readonly IndexedItem[] _index;
        private T[]? _stockItems;
        private readonly bool _weapons;
        private readonly WeaponPickerCatalog? _catalog;
        private EquipmentSearchQuery? _lastQuery;
        private T[]? _lastResult;

        internal EquipmentSearch(IEnumerable<T> items, Func<T, string> getId, bool weapons)
        {
            _items = items.ToArray();
            _index = new IndexedItem[_items.Length];
            _weapons = weapons;
            _catalog = weapons ? WarehouseWeaponCatalog.Value : null;
            var catalog = _catalog?.Entries;
            var mods = _catalog?.ModIds;
            for (var i = 0; i < _items.Length; i++)
            {
                var id = getId(_items[i]);
                var entry = catalog?.GetValueOrDefault(id)
                    ?? new EquipmentSearchEntry(weapons ? WarehouseWeaponName(id) : id, NormalizeEquipmentSearch(id),
                        weapons ? "" : string.Join("|", AircraftSearchTerms(id).Select(NormalizeEquipmentSearch)));
                _index[i] = new IndexedItem(_items[i], id, entry, mods?.Contains(id) == true);
            }
        }

        internal T[] Filter(EquipmentSearchQuery query)
        {
            if (query.IsEmpty)
                return query.HideMods ? (_stockItems ??= _index.Where(item => !item.IsMod).Select(item => item.Item).ToArray()) : _items;
            if (_lastQuery == query) return _lastResult!;

            var roleAlias = !_weapons ? null : query.Normalized switch
            {
                "ASM" or "ANTISHIP" or "ANTISHIPMISSILE" or "ANTISHIPMISSILES" => "|ASM|",
                "ARM" or "ANTIRADIATION" or "ANTIRADIATIONMISSILE" or "ANTIRADIATIONMISSILES"
                    or "ANTIRADAR" => "|ARM|",
                _ => null
            };
            // Resolve nicknames once per query. "Hip" must not also match "anti-ship".
            var qualifier = query.Qualifier ?? query.Normalized;
            var plane = _catalog?.AircraftTerms.Contains(qualifier) == true ? qualifier : null;
            string? store = null;
            if (plane is null && _catalog is not null && query.Term.Contains(' '))
            {
                // Pick the longest aircraft name on either end. Store names can themselves
                // contain spaces or end in a family word (e.g. "Laser Guided Bomb").
                int split = 0;
                var text = query.Normalized;
                foreach (char ch in query.Term)
                {
                    if (char.IsLetterOrDigit(ch)) split++;
                    if (ch != ' ' || split == 0 || split >= text.Length) continue;
                    if (split > (plane?.Length ?? 0) && split <= _catalog.MaxAircraftTerm &&
                        _catalog.AircraftTerms.Contains(text[..split]))
                        (plane, store) = (text[..split], text[split..]);
                    if (text.Length - split > (plane?.Length ?? 0) && text.Length - split <= _catalog.MaxAircraftTerm &&
                        _catalog.AircraftTerms.Contains(text[split..]))
                        (plane, store) = (text[split..], text[..split]);
                }
                store = store switch { "PODS" => "POD", "GUNPODS" => "GUNPOD", _ => store };
            }
            var storeFamily = query.Family;
            if (store is not null && EquipmentSearchQuery.StoreFamily(store) is { } compoundFamily)
            {
                storeFamily = compoundFamily;
                store = null;
            }
            var incompatiblePod = store is not null && _catalog!.RocketPods.TryGetValue(store, out var carriersForPod)
                && !carriersForPod.Contains(plane!);
            // Match designations at the start of any loadout alias. A substring
            // also picks up "Heatblur" and the C in "AGM-12C Bullpup".
            var designation = store is "BLU" or "CBU" || (store is { Length: > 3 } && char.IsDigit(store[3])
                && (store.StartsWith("BLU", StringComparison.Ordinal) || store.StartsWith("CBU", StringComparison.Ordinal)))
                ? "|" + store : null;
            if (plane is not null) plane = "|" + plane + "|";
            var result = new List<T>();
            foreach (var item in _index)
            {
                if (query.HideMods && item.IsMod) continue;
                if (query.Prefix is not null && !item.Id.StartsWith(query.Prefix, StringComparison.OrdinalIgnoreCase)) continue;
                if (_weapons && store is null && storeFamily is { } family)
                {
                    var term = query.Qualifier ?? qualifier;
                    // A shared rack may carry rockets on one airframe and only missiles on another.
                    var carriers = item.Id.StartsWith(family, StringComparison.Ordinal)
                        ? item.Entry.Aircraft : item.Entry.MountAircraft?.GetValueOrDefault(family);
                    if (carriers is not null && (carriers.Contains(plane ?? term, StringComparison.Ordinal)
                        || plane is null && item.Entry.MatchesStore(term)))
                    {
                        result.Add(item.Item);
                        continue;
                    }
                    // Some DCS loadout names end in "Rocket" or "Rack" even in other stock categories.
                    if (term.Length == 0 || plane is not null) continue;
                }
                if (plane is not null)
                {
                    if ((!incompatiblePod && item.Entry.Aircraft.Contains(plane, StringComparison.Ordinal) &&
                         (store is null || (designation is null ? item.Entry.MatchesStore(store) :
                             item.Entry.SearchNames.Contains(designation, StringComparison.Ordinal)))) ||
                        (store is not null && (item.Entry.MatchesStore(query.Normalized) ||
                            item.Entry.Aircraft.Contains(query.Normalized, StringComparison.Ordinal))))
                        result.Add(item.Item);
                    continue;
                }
                if (roleAlias is not null)
                {
                    if (item.Entry.SearchNames.Contains(roleAlias, StringComparison.Ordinal))
                        result.Add(item.Item);
                    continue;
                }

                if (item.Id.Contains(query.Term, StringComparison.OrdinalIgnoreCase) ||
                    item.Entry.Label.Contains(query.Term, StringComparison.OrdinalIgnoreCase) ||
                    query.Normalized.Length > 0 &&
                    (item.Entry.MatchesStore(query.Normalized) || item.Entry.Aircraft.Contains(query.Normalized, StringComparison.Ordinal)))
                {
                    result.Add(item.Item);
                }
            }

            _lastQuery = query;
            return _lastResult = result.ToArray();
        }
    }

    // Equipment lookups also accept family names and reporting names. Keep these out
    // of the separate aircraft-selection filters, where individual variants matter.
    private static IEnumerable<string> WeaponAircraftTerms(string id)
    {
        foreach (var term in AircraftSearchTerms(id)) yield return term;
        var aliases = id.ToUpperInvariant() switch
        {
            "F-4E-45MC" => "F-4|F-4E|Phantom",
            "F-104G" => "F-104|Starfighter",
            "F-100D" => "F-100",
            "F111C" => "F-111|Aardvark",
            "F-15C" => "F-15",
            "F-15ESE" => "F-15|F-15E|Mudhen|Strike Eagle",
            "F-16C_50" => "F-16C|F-16C Block 50",
            "F-16V" => "POBIT|F-16V POBIT",
            "F-22A" => "F-22|Raptor",
            "F-15EX" => "F-15|Eagle II",
            "A-29B" => "A-29|Super Tucano",
            "JAS39GRIPEN" => "JAS 39|Gripen",
            "BRONCO-OV-10A" => "Bronco|OV-10|OV-10A",
            "AH-6L" or "AH-6" => "AH-6|Little Bird",
            "OH-6A" => "OH-6|Cayuse|Loach",
            "UH-60L" or "UH-60" => "UH-60|Black Hawk",
            "SU-30SM" or "SU-30" => "Su-30|Flanker C",
            "FA-18C_HORNET" => "F-18|F-18C|FA-18C",
            "A-4E-C" => "A-4|A-4E",
            "A-7E-CORSAIR-II" => "A-7|A-7E",
            "A-10A" or "A-10C" => "A-10",
            "A-10C_2" => "A-10|A-10C|A-10C II",
            "AV8BNA" => "AV-8|Harrier B",
            "EUROFIGHTER" or "SYN_TYPHOONFGR4" => "Eurofighter|Typhoon|EF-2000|Eurofighter Typhoon",
            "JF-17" => "Dragon",
            "M-2000C" => "M-2000|Mirage|Mirage 2000C",
            "M2000D" => "Mirage|Mirage 2000D",
            "MI-28NE" => "Mi-28|Havoc",
            "J-11A" => "J-11|Flanker L",
            "SU-33" => "Sea Flanker",
            "MIG-19P" => "MiG-19",
            "MIG-21BIS" => "MiG-21",
            "KA-50" or "KA-50_3" => "Shark",
            "MI-24P" => "Mi-24",
            "MI-8MT" => "Mi-8",
            "AH-64D_BLK_II" => "AH-64|AH-64D",
            "CH-47FBL1" => "CH-47|CH-47F",
            "MV-22B" => "V-22|MV-22",
            "C-130J-30" => "C-130J|Herc|Super Hercules",
            "MOSQUITOFBMKVI" => "Mosquito",
            "BF-109K-4" => "Bf-109",
            _ when id.StartsWith("F-14A", StringComparison.Ordinal) => "F-14|F-14A",
            _ when id.StartsWith("F-14B", StringComparison.Ordinal) => "F-14|F-14B",
            _ when id.StartsWith("F-5E", StringComparison.Ordinal) => "F-5|F-5E|Tiger",
            _ when id.StartsWith("F-86", StringComparison.Ordinal) => "F-86|F-86F",
            _ when id.StartsWith("MiG-15", StringComparison.Ordinal) => "MiG-15",
            _ when id.StartsWith("MiG-29", StringComparison.Ordinal) => "MiG-29",
            _ when id.StartsWith("Mirage-F1", StringComparison.Ordinal) => "Mirage|Mirage F1",
            _ when id.StartsWith("L-39", StringComparison.Ordinal) => "L-39|Maya",
            _ when id.StartsWith("C-101", StringComparison.Ordinal) => "C-101|Aviojet",
            _ when id.StartsWith("SA342", StringComparison.Ordinal) => "SA342",
            _ when id.StartsWith("MB-339", StringComparison.Ordinal) => "MB-339",
            _ when id.StartsWith("P-47", StringComparison.Ordinal) => "P-47|P-47D",
            _ when id.StartsWith("P-51", StringComparison.Ordinal) => "P-51|P-51D",
            _ when id.StartsWith("Spitfire", StringComparison.Ordinal) => "Spitfire",
            _ when id.StartsWith("F4U-", StringComparison.Ordinal) => "F4U",
            _ when id.StartsWith("FW-190", StringComparison.Ordinal) => "Fw-190",
            _ => ""
        };
        foreach (var alias in aliases.Split('|', StringSplitOptions.RemoveEmptyEntries))
            yield return alias;
    }

    private static IEnumerable<string> AircraftSearchTerms(string id)
    {
        yield return id;
        var name = id.ToUpperInvariant();
        var aliases = name switch
        {
            "FA-18C_HORNET" or "F/A-18C" => "Hornet|F/A-18",
            "FA-18E" or "FA-18F" or "F/A-18E" or "F/A-18F" => "Super Hornet|F/A-18",
            "HERCULES" or "C-130" or "C-130J-30" => "Hercules|C-130",
            "A-10A" or "A-10C" or "A-10C_2" => "Warthog|Thunderbolt II",
            "AV8BNA" => "Harrier|AV-8B",
            "KA-50" or "KA-50_3" => "Black Shark",
            "UH-1H" => "Huey",
            "OH58D" or "OH-58D" => "Kiowa|OH-58",
            "M-2000C" => "Mirage 2000",
            "AJS37" => "Viggen",
            "JF-17" => "Thunder",
            "A-4E-C" => "Skyhawk",
            "A-7E-CORSAIR-II" => "Corsair II",
            "F-100D" => "Super Sabre",
            "MV-22B" => "Osprey",
            "J-11A" => "Flanker",
            "MIG-29 FULCRUM" => "Fulcrum|MiG-29A|MiG-29A Fulcrum",
            "SU-27" or "SU-33" => "Flanker",
            "SU-25" or "SU-25T" => "Frogfoot",
            "MIG-19P" => "Farmer",
            "YAK-52" => "Yak",
            _ when name.StartsWith("F4U-", StringComparison.Ordinal) => "Corsair",
            _ when name.StartsWith("F-5E", StringComparison.Ordinal) => "Tiger II",
            _ when name.StartsWith("F-86", StringComparison.Ordinal) => "Sabre",
            _ when name.StartsWith("MIG-15", StringComparison.Ordinal) => "Fagot",
            _ when name.StartsWith("L-39", StringComparison.Ordinal) => "Albatros",
            _ when name.StartsWith("P-51", StringComparison.Ordinal) => "Mustang",
            _ when name.StartsWith("P-47", StringComparison.Ordinal) => "Thunderbolt|Jug",
            _ when name.StartsWith("BF-109", StringComparison.Ordinal) => "Messerschmitt",
            _ when name.StartsWith("FW-190", StringComparison.Ordinal) => "Focke-Wulf",
            _ when name.StartsWith("AH-64", StringComparison.Ordinal) => "Apache",
            _ when name.StartsWith("CH-47", StringComparison.Ordinal) => "Chinook",
            _ when name.StartsWith("F-14", StringComparison.Ordinal) => "Tomcat",
            _ when name.StartsWith("F-15", StringComparison.Ordinal) => "Eagle",
            _ when name.StartsWith("F-16", StringComparison.Ordinal) => "Viper|Fighting Falcon|F-16",
            _ when name.StartsWith("F-4E", StringComparison.Ordinal) => "Phantom II",
            _ when name.StartsWith("MIG-21", StringComparison.Ordinal) => "Fishbed",
            _ when name.StartsWith("MIG-29", StringComparison.Ordinal) => "Fulcrum",
            _ when name.StartsWith("MI-24", StringComparison.Ordinal) => "Hind",
            _ when name.StartsWith("MI-8", StringComparison.Ordinal) => "Hip",
            _ when name.StartsWith("SA342", StringComparison.Ordinal) => "Gazelle",
            _ => ""
        };
        foreach (var alias in aliases.Split('|', StringSplitOptions.RemoveEmptyEntries))
            yield return alias;
    }

    private static string NormalizeEquipmentSearch(string input) =>
        string.Concat(input.Where(char.IsLetterOrDigit)).ToUpperInvariant();
}
