namespace FootholdConfigManager;

internal sealed partial class WeatherWindow
{
    private readonly List<Action> _languageBindings = new();
    private bool _registerLanguageBindings = true;
    private Func<string>? _localizedStatusText;
    private Func<string>? _localizedImportText;
    private Func<string> _localizedInstallationText = () => ManagerLocalization.Translate("DCS installation · detecting presets…");

    internal void RefreshLanguage()
    {
        SuspendLayout();
        var updating = _updating;
        _updating = true;
        try
        {
            foreach (var apply in _languageBindings) apply();
            ((WeatherChoiceBox)_profiles).RefreshLocalizedItems();
            ((WeatherChoiceBox)_cloudPreset).RefreshLocalizedItems();
            ((WeatherChoiceBox)_haloMode).RefreshLocalizedItems();
            _date.RefreshDateLanguage();
            RefreshInstallationStatus();
            if (_localizedStatusText is { } status) _status.Text = status();
            if (_localizedImportText is { } imported) _importMessage.Text = imported();
            if (_cloudPreset.SelectedItem is CloudChoice choice)
            {
                _selectedCloud.Text = choice.ToString();
                RefreshBaseRangeText(choice, _base.Minimum, _base.Maximum);
            }
            _workspaceTabs.Invalidate();
        }
        finally
        {
            _updating = updating;
            ResumeLayout();
        }
        RefreshSummary();
        RefreshApplyAvailability();
    }

    private void SetInstallationStatus(Func<string> text)
    {
        _localizedInstallationText = text;
        RefreshInstallationStatus();
    }

    private void RefreshInstallationStatus() => _installStatus.Text = _localizedInstallationText();

    private void SetImportMessage(Func<string> text)
    {
        _localizedImportText = text;
        _importMessage.Text = text();
    }

    private void SetStatus(Func<string> text, bool error = false)
    {
        SetStatus(text(), error);
        _localizedStatusText = text;
    }

    private void BindLanguage(Action apply, bool applyImmediately = true)
    {
        if (applyImmediately) apply();
        if (_registerLanguageBindings) _languageBindings.Add(apply);
    }

    private T BindText<T>(T control, Func<string> text) where T : Control
    {
        BindLanguage(() => control.Text = text());
        return control;
    }

    private void BindAccessibleName(Control control, Func<string> text) =>
        BindLanguage(() => control.AccessibleName = text());

    private sealed record LocalizedWeatherChoice(Func<string> Text)
    {
        public override string ToString() => Text();
    }
}
