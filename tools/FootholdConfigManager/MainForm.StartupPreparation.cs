namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    private long _configPreparationVersion;
    private readonly HashSet<string> _preparedUnviewedCategories = new(StringComparer.OrdinalIgnoreCase);
    private LoadingScreenController? _loadingScreen;
    private bool _startupPreparationPending;
    private bool _startupPresentationHeld;

    internal void ConfigureStartupPreparation(LoadingScreenController loading)
    {
        _loadingScreen = loading;
        _startupPreparationPending = true;
        HoldStartupPresentation();
    }

    internal void HoldStartupPresentation()
    {
        // Retain managed visibility for HWND warming without exposing the native startup window.
        _startupPresentationHeld = true;
        if (IsHandleCreated) SendZoomRedrawMessage(Handle, 0x000B, IntPtr.Zero, IntPtr.Zero);
    }

    internal void ReleaseStartupPresentation()
    {
        _startupPresentationHeld = false;
        if (IsHandleCreated)
        {
            SendZoomRedrawMessage(Handle, 0x000B, new IntPtr(1), IntPtr.Zero);
            Invalidate(true);
        }
    }

    protected override void WndProc(ref Message message)
    {
        if (message.Msg == 0x0214) HoldEditorWidthForWindowResize(); // WM_SIZING
        base.WndProc(ref message);
        if (message.Msg == 0x0232) ReflowEditorAfterWindowResize(); // WM_EXITSIZEMOVE
        if (_startupPresentationHeld && message.Msg == 0x0047) // WM_WINDOWPOSCHANGED after native Show/handle recreation.
            HoldStartupPresentation();
    }

    internal void CompleteStartupPreparation()
    {
        var wasPending = _startupPreparationPending;
        _startupPreparationPending = false;
        if (wasPending) CompleteCategoryPresentation(GetSelectedCategoryName());
        if (_singleInstance is not null) _singleInstance.ModelReady(_requestAdminOnLoad);
        else if (_requestAdminOnLoad) UnlockAdminDesigner();
    }

    private void CompleteCategoryPresentation(string categoryName)
    {
        if (_optionsViewedCategory is not null || !_optionsPending.ContainsKey(categoryName))
            _optionsViewedCategory = categoryName;
        ApplyOptionsMarkers();
        if (_updatesPanel is { Visible: true } || !_preparedUnviewedCategories.Remove(categoryName)) return;
        var items = GetDesignerItems(categoryName, includeTableRows: false);
        AcknowledgeDisplayedImportedNewItems();
        AcknowledgeDisplayedBucketNewItems(categoryName,
            _categoryPanelCache.GetValueOrDefault(categoryName)?.Controls[EquipmentTabsName] is EquipmentTabView equipment
                ? VisibleEquipmentItems(equipment) : items);
        RefreshNewCategoryVisibility(categoryName, items);
        _categoryList.Invalidate();
    }

    private async Task PrepareConfigAppearanceAsync(IProgress<LoadingProgress> progress, CancellationToken token, bool refreshSelection = false)
    {
        var hiddenWorkspace = _configWorkspace is { Visible: false } ? _configWorkspace : null;
        try
        {
            // Prepare native controls under the radar, including when Mission settings covers Config.
            hiddenWorkspace?.Show();
            if (refreshSelection || _configZoomRefreshPending || IsRawCategorySelected())
            {
                RenderSelectedCategory();
                _configZoomRefreshPending = false;
            }
            await PrepareConfigViewsAsync(progress, token);
        }
        finally
        {
            if (hiddenWorkspace is { IsDisposed: false }) hiddenWorkspace.Hide();
        }
    }

    internal Task PrepareConfigViewsAsync(IProgress<LoadingProgress> progress, CancellationToken cancellationToken) =>
        PrepareCategoryViewsAsync(progress, cancellationToken, onlyCategory: null);

    private async Task PrepareCategoryViewsAsync(IProgress<LoadingProgress> progress, CancellationToken cancellationToken, string? onlyCategory)
    {
        cancellationToken.ThrowIfCancellationRequested();
        if (_document is null) return;
        var document = _document;
        var version = _configPreparationVersion;
        string[] categories = onlyCategory is null
            ? _categoryList.Items.Cast<object>().Select(GetCategoryItemName).ToArray()
            : [onlyCategory];
        _categoryPanelRecency.EnsureCapacityAtLeast(Math.Max(1, categories.Length));
        if (_startupPreparationPending) RenderSelectedCategory();
        var rendered = _renderedCategoryName;
        var viewed = _optionsViewedCategory;
        var activeCategory = _activeImportedNewCategoryName;
        var activeKeys = _activeImportedNewEntryKeys.ToArray();
        SaveRenderedCategoryScroll();
        var scroll = _categoryScrollPositions.ToArray();
        try
        {
            for (var index = 0; index < categories.Length; index++)
            {
                cancellationToken.ThrowIfCancellationRequested();
                if (IsDisposed || Disposing || !ReferenceEquals(document, _document) || version != _configPreparationVersion)
                    throw new OperationCanceledException("Config preparation became obsolete.");
                var category = categories[index];
                progress.Report(new LoadingProgress(ManagerLocalization.Translate("Preparing {0}…", GetLocalizedCategoryDisplayName(category)), index, categories.Length));
                RenderCategory(category, force: false, preparing: true);
                EditorSection.RunLayoutPass(_formHost.PerformLayout);
                // Finish pending row and header sizing before this page can be detached.
                foreach (var grid in EnumerateChildControls<SmoothDataGridView>(_formHost))
                    if (grid.Visible) grid.FlushPendingCompactHeightLayout();
                // The local switch holds the editor until the selected page is restored.
                if (onlyCategory is null)
                {
                    _formHost.Update();
                    await Task.Yield();
                }
            }
            progress.Report(new LoadingProgress(ManagerLocalization.Translate("Configuration views ready"), categories.Length, categories.Length));
        }
        finally
        {
            if (!IsDisposed && !Disposing && ReferenceEquals(document, _document) && version == _configPreparationVersion)
            {
                _activeImportedNewEntryKeys.Clear();
                _activeImportedNewEntryKeys.UnionWith(activeKeys);
                _activeImportedNewCategoryName = activeCategory;
                _optionsViewedCategory = viewed;
                if (rendered is not null) RenderCategory(rendered, force: false, preparing: true);
                _categoryScrollPositions.Clear();
                foreach (var position in scroll) _categoryScrollPositions[position.Key] = position.Value;
                if (rendered is not null) RestoreCategoryScroll(rendered, _uiViewGeneration.Current);
                _optionsViewedCategory = viewed;
            }
            _loadingForm = false;
        }
    }
}
