namespace FootholdConfigManager;

internal sealed partial class WeatherWindow
{
    private WeatherSettings? _legacyDynamicSettings;

    internal WeatherSettings ReadSettings() => CaptureSettings(commitMissionDate: true);

    private WeatherSettings CaptureSettings(bool commitMissionDate)
    {
        if (_legacyDynamicSettings is not null)
            throw new InvalidDataException(ManagerLocalization.Translate("This saved profile uses dynamic weather. Choose a static profile, or turn off Apply Weather to edit mission options only."));
        if (_catalog is null || _cloudPreset.SelectedItem is not CloudChoice cloud)
            throw new InvalidDataException(ManagerLocalization.Translate("Choose a DCS installation and load its presets first."));
        if (_fogMode.SelectedIndex == 2 && !TryCommitFogInputs())
            throw new InvalidDataException(_fogError.Text);
        if (commitMissionDate) CommitSelectedMissionDate();
        var settings = new WeatherSettings
        {
            CloudMode = cloud.Mode, CloudPreset = cloud.Preset?.Id, CloudBaseMeters = _baseMeters,
            CloudBaseMinimumMeters = cloud.Preset?.MinimumBaseMeters ?? 0,
            CloudBaseMaximumMeters = cloud.Preset?.MaximumBaseMeters ?? 30000,
            CloudThicknessMeters = (double)_thickness.Value, CloudDensity = (int)_density.Value,
            Precipitation = _precipitation.SelectedIndex,
            Wind8000 = Wind(0), Wind2000 = Wind(1), GroundWind = Wind(2),
            TemperatureC = (double)_temperature.Value, PressureMmHg = _pressureMmHg,
            VisibilityMeters = (double)_visibility.Value * 1000,
            TurbulenceMps = _turbulence.Value == _turbulence.Maximum ? WeatherSettings.MaxTurbulenceMps
                : (double)_turbulence.Value * WeatherSettings.KnotsToMps,
            FogMode = _fogMode.SelectedIndex == 0 ? "off" : _fogMode.SelectedIndex == 1 ? "auto" : "manual",
            DustEnabled = _dust.Checked, DustVisibilityMeters = (double)_dustVisibility.Value,
            HaloMode = (_haloMode.SelectedItem as DcsHaloPreset)?.Id ?? "auto",
            HaloCrystalPreset = (_crystals.SelectedItem as DcsHaloPreset)?.Id,
            ChangeDateTime = _changeTime.Checked || _changeDate.Checked, ChangeStartTime = _changeTime.Checked, ChangeMissionDate = _changeDate.Checked, MissionDate = _date.Value.Date,
            StartTimeSeconds = SelectedStartTime.TotalSeconds
        };
        if (settings.FogMode == "manual")
            settings.FogFrames = _fogFrames.Select(CopyFogFrame).ToList();
        settings.Validate();
        return settings;

        WeatherWind Wind(int index) => new()
        {
            SpeedMps = _windSpeed[index].Value == _windSpeed[index].Maximum ? WeatherSettings.MaxWindMps
                : (double)_windSpeed[index].Value * WeatherSettings.KnotsToMps,
            DirectionTo = ((double)_windDirection[index].Value + (_windConvention.SelectedIndex == 1 ? 180 : 0)) % 360
        };
    }

    private void ApplySettings(WeatherSettings settings)
    {
        settings.Validate();
        _preferences.Current = settings;
        _legacyDynamicSettings = settings.DynamicWeather ? settings : null;
        _updating = true;
        try
        {
            if (_catalog is not null)
            {
                var choice = _cloudPreset.Items.Cast<CloudChoice>().FirstOrDefault(item =>
                    item.Mode == settings.CloudMode && (item.Preset is null || item.Preset.Id == settings.CloudPreset));
                _cloudPreset.SelectedItem = choice ?? _cloudPreset.Items.Cast<CloudChoice>().First(item => item.Preset is not null);
            }
            _baseMeters = settings.CloudBaseMeters;
            Set(_thickness, settings.CloudThicknessMeters);
            Set(_density, settings.CloudDensity);
            _precipitation.SelectedIndex = Math.Clamp(settings.Precipitation, 0, 4);
            var winds = new[] { settings.Wind8000, settings.Wind2000, settings.GroundWind };
            for (var i = 0; i < winds.Length; i++)
            {
                Set(_windSpeed[i], winds[i].SpeedMps / WeatherSettings.KnotsToMps);
                Set(_windDirection[i], (winds[i].DirectionTo + (_windConvention.SelectedIndex == 1 ? 180 : 0)) % 360);
                _windArrow[i].BearingTo = ((double)_windDirection[i].Value + (_windConvention.SelectedIndex == 1 ? 180 : 0)) % 360;
            }
            RefreshLinkedWind();
            _previousConvention = _windConvention.SelectedIndex;
            Set(_temperature, settings.TemperatureC);
            _pressureMmHg = settings.PressureMmHg;
            RenderPressure();
            Set(_visibility, settings.VisibilityMeters / 1000);
            Set(_turbulence, settings.TurbulenceMps / WeatherSettings.KnotsToMps);
            _fogMode.SelectedIndex = settings.FogMode == "off" ? 0 : settings.FogMode == "auto" ? 1 : 2;
            LoadFogFrames(settings.FogFrames);
            _haloMode.SelectedItem = _haloMode.Items.Cast<DcsHaloPreset>().FirstOrDefault(item => item.Id == settings.HaloMode)
                ?? _haloMode.Items.Cast<DcsHaloPreset>().First(item => item.Id == "auto");
            _crystals.SelectedItem = _crystals.Items.Cast<DcsHaloPreset>().FirstOrDefault(item => item.Id == settings.HaloCrystalPreset);
            if (_crystals.SelectedIndex < 0 && _crystals.Items.Count > 0) _crystals.SelectedIndex = 0;
            _dust.Checked = settings.DustEnabled;
            Set(_dustVisibility, Math.Clamp(settings.DustVisibilityMeters, WeatherSettings.MinDustMeters, WeatherSettings.MaxDustMeters));
            _changeTime.Checked = settings.ChangeDateTime && settings.ChangeStartTime != false;
            _changeDate.Checked = settings.ChangeDateTime && settings.ChangeMissionDate;
            _date.SetDateValue(settings.MissionDate.Date < _date.MinDate ? _date.MinDate
                : settings.MissionDate.Date > _date.MaxDate ? _date.MaxDate : settings.MissionDate.Date);
            SelectedStartTime = TimeSpan.FromSeconds(Math.Clamp(settings.StartTimeSeconds, 0, 86399));
        }
        finally { _updating = false; }
        RenderCloudSelection();
        RefreshOptionVisibility();
        RefreshSummary();

        static void Set(NumericUpDown control, double value) =>
            control.Value = Math.Clamp((decimal)value, control.Minimum, control.Maximum);
    }

    private void PopulateHaloChoices(WeatherSettings settings)
    {
        var previous = _updating;
        _updating = true;
        try
        {
            _haloMode.Items.Clear();
            _haloMode.Items.Add(DcsHaloPreset.Off);
            _haloMode.Items.Add(DcsHaloPreset.Automatic);
            foreach (var mode in _catalog!.HaloPresets) _haloMode.Items.Add(mode);
            _crystals.Items.Clear();
            foreach (var preset in _catalog.CrystalPresets) _crystals.Items.Add(preset);
            _haloMode.SelectedItem = _haloMode.Items.Cast<DcsHaloPreset>().FirstOrDefault(mode => mode.Id == settings.HaloMode)
                ?? _haloMode.Items.Cast<DcsHaloPreset>().First(mode => mode.Id == "auto");
            _crystals.SelectedItem = _crystals.Items.Cast<DcsHaloPreset>().FirstOrDefault(preset => preset.Id == settings.HaloCrystalPreset);
            if (_crystals.SelectedIndex < 0 && _crystals.Items.Count > 0) _crystals.SelectedIndex = 0;
        }
        finally { _updating = previous; }
    }

    private void OptionsChanged()
    {
        if (_updating || _busy) return;
        if (_windArrow.Any(dial => dial is { IsDragging: true })) return;
        if (_profiles.Items.Count > 0) _profiles.SelectedIndex = 0;
        RefreshSummary();
    }

    private void RefreshSummary()
    {
        if (_updating || _windSpeed[2] is null || _pressureUnit is null) return;
        if (_workspaceTabs.SelectedIndex == 2)
        {
            _summary.Text = ManagerLocalization.Translate("Import selected settings into the editors; the source MIZ stays unchanged.");
            return;
        }
        var timeDescription = _changeTime.Checked || _changeDate.Checked
            ? ManagerLocalization.Translate("{0} · {1}", _changeDate.Checked ? _date.DateDraftSummary : ManagerLocalization.Translate("Keep mission date"), _changeTime.Checked ? SelectedStartTime.ToString(@"hh\:mm\:ss") : ManagerLocalization.Translate("Keep mission time"))
            : ManagerLocalization.Translate("Keep mission date & time");
        if (!_applyWeather.Checked)
        {
            _summary.Text = _changeTime.Checked || _changeDate.Checked ? (_applyMissionOptions.Checked ? ManagerLocalization.Translate("{0} · Mission options included", timeDescription) : timeDescription)
                : _applyMissionOptions.Checked ? ManagerLocalization.Translate("Mission options will be applied on drop.") : ManagerLocalization.Translate("Select settings to apply.");
            return;
        }
        if (_workspaceTabs.SelectedIndex == 1)
        {
            _summary.Text = _applyMissionOptions.Checked ? ManagerLocalization.Translate("Mission options will be applied on drop.") : ManagerLocalization.Translate("Mission options are not included in this export.");
            return;
        }
        if (_legacyDynamicSettings is not null) { _summary.Text = ManagerLocalization.Translate("Unsupported dynamic profile · choose a static profile, or apply mission options only."); return; }
        if (_catalog is null) { _summary.Text = ManagerLocalization.Translate("Choose a DCS installation to prepare weather."); return; }
        var cloud = _cloudPreset.SelectedItem as CloudChoice;
        _summary.Text = ManagerLocalization.Translate("{0} · {1:N0} {2} base · ground wind {3:0} kt · {4:0.#} °C · {5:0.##} {6} · {7}",
            cloud?.ToString() ?? ManagerLocalization.Translate("Clouds"), _base.Value, _baseUnit.SelectedIndex == 0 ? "ft" : "m",
            _windSpeed[2].Value, _temperature.Value, _pressure.Value, _pressureUnit.Text, timeDescription);
    }

    private static double FogSeconds(string value)
    {
        var parts = value.Split(':');
        if (parts.Length is < 2 or > 3
            || !int.TryParse(parts[0], out var hours) || !int.TryParse(parts[1], out var minutes)
            || hours < 0 || minutes < 0 || minutes > 59)
            throw new InvalidDataException(ManagerLocalization.Translate("Enter time after mission start as HH:mm or HH:mm:ss (for example 00:15:30)."));
        var seconds = 0;
        if (parts.Length == 3 && (!int.TryParse(parts[2], out seconds) || seconds < 0 || seconds > 59))
            throw new InvalidDataException(ManagerLocalization.Translate("Invalid fog time seconds."));
        return hours * 3600d + minutes * 60 + seconds;
    }
}
