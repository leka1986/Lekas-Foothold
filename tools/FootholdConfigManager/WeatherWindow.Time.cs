namespace FootholdConfigManager;

internal sealed partial class WeatherWindow
{
    private NumericUpDown _timeHours = null!;
    private NumericUpDown _timeMinutes = null!;

    private bool IsMissionDateSelected => _changeDate.Checked;

    private void CommitSelectedMissionDate()
    {
        if (IsMissionDateSelected) _date.CommitDateText();
    }

    private void MissionDateInputChanged()
    {
        if (_fogMissionClock is not null) RefreshFogClock();
        if (_updating || _busy) return;
        RefreshApplyAvailability();
        OptionsChanged();
        SetMissionDateStatus();
    }

    private void SetMissionDateStatus()
    {
        var dateSelected = IsMissionDateSelected;
        SetStatus(
            () => (dateSelected ? _date.DateDraftError : null) ??
                (dateSelected
                    ? ManagerLocalization.Translate("Mission date updated.")
                    : ManagerLocalization.Translate("Mission date will be kept unchanged.")),
            dateSelected && _date.DateDraftError is not null);
    }

    private TimeSpan SelectedStartTime
    {
        get => new((int)_timeHours.Value, (int)_timeMinutes.Value, 0);
        set
        {
            var previous = _updating;
            _updating = true;
            try
            {
                _timeHours.Value = value.Hours;
                _timeMinutes.Value = value.Minutes;
                if (_fogMissionClock is not null) RefreshFogClock();
            }
            finally { _updating = previous; }
        }
    }

    private TableLayoutPanel BuildTimeEditor()
    {
        _timeHours = Number("WeatherStartHours", 0, 23, 8, notify: false);
        _timeMinutes = Number("WeatherStartMinutes", 0, 59, 45, notify: false);
        foreach (var number in new[] { _timeHours, _timeMinutes })
            number.ValueChanged += (_, _) =>
            {
                if (_updating) return;
                RefreshFogClock();
                OptionsChanged();
            };
        foreach (var number in new[] { _timeHours, _timeMinutes })
        {
            var editor = (WeatherNumberBox)number;
            editor.ShowSpinner = true;
            editor.PadToTwoDigits = true;
            editor.Margin = Padding.Empty;
        }
        BindAccessibleName(_timeHours, () => ManagerLocalization.Translate("Start time hours"));
        BindAccessibleName(_timeMinutes, () => ManagerLocalization.Translate("Start time minutes"));
        var time = new TableLayoutPanel { Name = "WeatherStartTime", Dock = DockStyle.Top, AutoSize = true,
            ColumnCount = 3, RowCount = 2, MaximumSize = new Size(W(188), 0), Margin = Padding.Empty };
        time.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, W(86)));
        time.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, W(16)));
        time.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, W(86)));
        time.RowStyles.Add(new RowStyle(SizeType.AutoSize));
        time.RowStyles.Add(new RowStyle(SizeType.AutoSize));
        time.Controls.Add(BindText(new Label { AutoSize = true, Font = _captionFont,
            Margin = new Padding(0, 0, 0, W(6)) }, () => ManagerLocalization.Translate("Hours")), 0, 0);
        time.Controls.Add(BindText(new Label { AutoSize = true, Font = _captionFont,
            Margin = new Padding(0, 0, 0, W(6)) }, () => ManagerLocalization.Translate("Minutes")), 2, 0);
        time.Controls.Add(_timeHours, 0, 1);
        time.Controls.Add(new Label { Text = ":", Dock = DockStyle.Fill, TextAlign = ContentAlignment.MiddleCenter,
            Margin = Padding.Empty }, 1, 1);
        time.Controls.Add(_timeMinutes, 2, 1);
        return time;
    }
}
