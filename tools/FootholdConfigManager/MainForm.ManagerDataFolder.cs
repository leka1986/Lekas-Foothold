namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    internal ManagerDataLocation.Change? DataFolderChange { get; private set; }
    private bool _managerDataFolderRestartPending;

    private void SaveWindowSizeOnClose(object? sender, FormClosingEventArgs args)
    {
        try { SaveWindowSize(); }
        catch (Exception error) when (ManagerDataLocation.IsManaged && ManagerDataLocation.IsFolderError(error))
        {
            var result = MessageBox.Show(this,
                ManagerLocalization.Translate("The Manager could not save its preferences.") + Environment.NewLine + error.Message +
                Environment.NewLine + Environment.NewLine + ManagerLocalization.Translate("Close anyway?"),
                "Foothold Config Manager", MessageBoxButtons.YesNo, MessageBoxIcon.Warning, MessageBoxDefaultButton.Button2);
            args.Cancel = result != DialogResult.Yes;
            // Use the last saved copy if the unavailable folder still exists when the transfer runs.
        }
    }

    private async Task ChangeManagerDataFolderAsync()
    {
        if (_managerDataFolderRestartPending || _configLoadingOperation || _missionDownloadBusy || _updatesInstalling)
        {
            SetStatus(ManagerLocalization.Translate("Finish the current operation before changing the Manager data folder."));
            return;
        }
        using var dialog = new ManagerDataFolderDialog(RuntimeSettings.SettingsDirectory, this);
        if (dialog.ShowDialog(this) != DialogResult.OK || dialog.Selection is not { } change) return;
        if (change.Restart)
        {
            _managerDataFolderRestartPending = true;
            try { await SettleBackgroundMissionScanAsync(CancellationToken.None); }
            finally { _managerDataFolderRestartPending = false; }
            if (IsDisposed || Disposing) return;
            DataFolderChange = change;
            Close();
            if (!IsDisposed) DataFolderChange = null;
        }
        else
        {
            DataFolderChange = change;
            SetStatus(ManagerLocalization.Translate("The Manager data folder will change when you close the Manager."));
        }
    }
}
