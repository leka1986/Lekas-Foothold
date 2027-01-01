namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    private Button? _languageButton;
    private readonly Dictionary<(Font Font, int Dpi), int> _languageMenuTextWidths = new();
    private readonly ManagerLanguageBindings _shellLanguage = new();

    private T BindShellText<T>(T control, string english) where T : Control
    {
        _shellLanguage.Bind(text => control.Text = text, english);
        return control;
    }

    private void RefreshConfigSelectorCaptions()
    {
        var selectedInstance = _instanceBox.SelectedIndex;
        if (_instanceBox.SelectedItem is string)
        {
            var loading = _loadingInstances;
            _loadingInstances = true;
            try
            {
                _instanceBox.Items[selectedInstance] = ManagerLocalization.Translate("No saved instance selected");
                _instanceBox.SelectedIndex = selectedInstance;
            }
            finally { _loadingInstances = loading; }
        }

        var selectedVariant = _configVariantBox.SelectedIndex;
        var loadingVariants = _loadingConfigVariants;
        _loadingConfigVariants = true;
        try
        {
            for (var index = 0; index < _configVariantBox.Items.Count; index++)
            {
                if (_configVariantBox.Items[index] is not ConfigVariantItem item) continue;
                var caption = GetLocalizedConfigVariantLabel(item.Path);
                if (item.Label != caption)
                    _configVariantBox.Items[index] = item with { Label = caption };
            }
            _configVariantBox.SelectedIndex = selectedVariant;
            ApplyConfigVariantSelectorVisibility(_configVariantBox.Items.Count > 1);
        }
        finally { _loadingConfigVariants = loadingVariants; }
    }

    private void BindShellToolbarHelp(Control control, string english) =>
        _shellLanguage.Bind(text => SetToolbarHelp(control, text), english);

    private ToolStripMenuItem AddLocalizedShellMenuItem(ContextMenuStrip menu, string english, EventHandler click)
    {
        var item = new ToolStripMenuItem(english, null, click);
        _shellLanguage.Bind(text => item.Text = text, english);
        menu.Items.Add(item);
        return item;
    }

    private static string LocalizeLockReason(string reason, bool includePrefix, bool conditionOnly = false)
    {
        if (ManagerLocalization.IsEnglish)
            return includePrefix ? reason : LockReasonAfterPrefix(reason);

        const string prefix = "Locked while ";
        if (!reason.StartsWith(prefix, StringComparison.Ordinal) || !reason.EndsWith('.'))
            return includePrefix ? ManagerLocalization.Translate(reason) : LockReasonAfterPrefix(reason);

        var conditions = reason[prefix.Length..^1].Split(" and ", StringSplitOptions.None);
        for (var index = 0; index < conditions.Length; index++)
        {
            var condition = conditions[index];
            var verbIndex = condition.LastIndexOf(" is ", StringComparison.Ordinal);
            if (verbIndex < 0)
            {
                conditions[index] = ManagerLocalization.Translate(condition);
                continue;
            }

            var name = ManagerLocalization.Translate(condition[..verbIndex]);
            var value = condition[(verbIndex + " is ".Length)..];
            conditions[index] = value switch
            {
                "enabled" => ManagerLocalization.Translate("{0} is enabled", name),
                "disabled" => ManagerLocalization.Translate("{0} is disabled", name),
                _ => ManagerLocalization.Translate("{0} is {1}", name,
                    value.Split(" or ", StringSplitOptions.None)
                        .Select(option => ManagerLocalization.Translate(option))
                        .Aggregate((left, right) => ManagerLocalization.Translate("{0} or {1}", left, right)))
            };
        }

        var conditionText = conditions.Aggregate((left, right) => ManagerLocalization.Translate("{0} and {1}", left, right));
        if (conditionOnly) return conditionText;
        return includePrefix
            ? ManagerLocalization.Translate("Locked while {0}.", conditionText)
            : " " + ManagerLocalization.Translate("while {0}.", conditionText);
    }

    private Button BuildLanguageButton()
    {
        var menu = new ContextMenuStrip { ShowImageMargin = false, ShowCheckMargin = true };
        foreach (var (code, name) in ManagerLocalization.Languages)
        {
            menu.Items.Add(new ToolStripMenuItem(name, null, async (_, _) => await SetManagerLanguageAsync(code))
            {
                Tag = code,
                Checked = code == _localization.Locale
            });
        }

        Button button = null!;
        button = MakeLeftToolButton(_localization.Text("Language") + " ▼",
            () => menu.Show(button, Point.Empty, ToolStripDropDownDirection.AboveRight),
            _localization.Text("LanguageHelp"));
        button.Name = "ManagerLanguage";
        button.AccessibleName = _localization.Text("Language");
        button.ContextMenuStrip = menu;
        button.Disposed += (_, _) => menu.Dispose();
        return button;
    }

    private int GetLanguageMenuTextWidth(ContextMenuStrip menu)
    {
        var metrics = (Font: menu.Font, Dpi: menu.DeviceDpi);
        if (_languageMenuTextWidths.TryGetValue(metrics, out var width)) return width;

        const TextFormatFlags flags = TextFormatFlags.SingleLine | TextFormatFlags.NoPadding | TextFormatFlags.NoPrefix;
        foreach (var (_, name) in ManagerLocalization.Languages)
            width = Math.Max(width, TextRenderer.MeasureText(name, metrics.Font, Size.Empty, flags).Width);
        _languageMenuTextWidths.Add(metrics, width);
        return width;
    }

    private async Task SetManagerLanguageAsync(string code)
    {
        if (_configLoadingOperation || _weatherWindow is { IsDisposed: false, IsBusy: true }) return;
        var next = ManagerLocalization.Load(code);
        var previous = _localization;
        if (next.Locale == previous.Locale) return;

        await RunConfigLoadingAsync(async (progress, token) =>
        {
            token.ThrowIfCancellationRequested();
            var previousPreference = _settings.UiLanguage;
            try
            {
                await ApplyManagerLanguageAsync(next, progress, token);
                token.ThrowIfCancellationRequested();
                _settings.UiLanguage = next.Locale;
                _settings.Save();
            }
            catch
            {
                _settings.UiLanguage = previousPreference;
                if (!IsDisposed && !Disposing && !ReferenceEquals(_localization, previous))
                    await ApplyManagerLanguageAsync(previous, progress, CancellationToken.None);
                throw;
            }
            SetStatus(_localization.Text("LanguageChanged"));
        }, CancellationToken.None, next.Text("ChangingLanguage"), errorTitle: previous.Text("LanguageChangeFailed"));
    }

    private async Task ApplyManagerLanguageAsync(ManagerLocalization language, IProgress<LoadingProgress> progress, CancellationToken token)
    {
        SaveRenderedCategoryScroll();
        RestoreConfigSearchHighlight();
        var selectedCategory = GetSelectedCategoryName();
        var firstVisibleCategory = _categoryList.TopIndex;
        _localization = language;
        ManagerLocalization.Activate(language);
        _fileMenuButton!.Text = language.Text("File") + " ▼";
        foreach (var item in _fileMenu!.Items.OfType<ToolStripMenuItem>())
            item.Text = language.Text(item.Name!);
        _saveButton!.Text = language.Text("Save");
        _undoButton!.Text = language.Text("Undo");
        _searchBox.CueText = language.Text("SearchSettings");
        _searchBox.Invalidate();
        var languageButton = _languageButton!;
        languageButton.AccessibleName = language.Text("Language");
        languageButton.Text = languageButton.AccessibleName + " ▼";
        SetToolbarHelp(languageButton, language.Text("LanguageHelp"));
        foreach (var item in languageButton.ContextMenuStrip!.Items.OfType<ToolStripMenuItem>())
            item.Checked = Equals(item.Tag, language.Locale);

        _shellLanguage.Refresh();
        UpdateFooterLabels();
        RefreshConfigSelectorCaptions();
        RefreshPresetToolbarLanguage();
        UpdateThemeButtonState();
        UpdateDcsDesanitizeButtonState();
        if (_weatherWindow is { IsDisposed: false }) _weatherWindow.RefreshLanguage();
        RefreshDownloadsAndUpdatesLanguage();
        var categoryNames = _categoryList.Items.Cast<object>().Select(GetCategoryItemName).ToArray();
        if (categoryNames.Length > 0)
        {
            SetCategoryListItems(categoryNames, selectedCategory);
            _categoryList.TopIndex = Math.Clamp(firstVisibleCategory, 0, categoryNames.Length - 1);
        }

        SizeTopToolbarButtons();
        LayoutPreviewHeader();
        LayoutPreviewFooter();
        StyleToolbarMenus();
        InvalidateCategoryAppearance();
        if (_document is not null)
            await PrepareConfigAppearanceAsync(progress, token, refreshSelection: true);
        RefreshConfigSearchResultsIfOpen();
    }
}
