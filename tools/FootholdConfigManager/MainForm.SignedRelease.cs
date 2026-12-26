#if !FOOTHOLD_USER_BUILD
namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    private void OpenSignedReleaseDialog()
    {
        if (!_adminUnlocked || AppMode.IsExportedUserBuild || _document is null) return;
        var projectDirectory = UserExeExporter.FindProjectDirectory();
        if (projectDirectory is null)
        {
            MessageBox.Show(this, ManagerLocalization.Translate("Open this action from the admin/source copy of the Manager."),
                ManagerLocalization.Translate("Signed Manager release"), MessageBoxButtons.OK, MessageBoxIcon.Information);
            return;
        }
        using var dialog = new SignedReleaseDialog(this, projectDirectory, _document.Metadata.ToJson(),
            text => (PreviewButton)MakeImportDialogButton(text))
        {
            Font = GetConfigValueFont(.6f),
            ClientSize = FittedDialogClientSize(860, 445, 540, 340),
            MinimumSize = FittedDialogMinimumSize(540, 340)
        };
        ApplyDialogChrome(dialog);
        dialog.ApplyCaption();
        using var modal = _loadingScreen?.SuspendForModal();
        dialog.ShowDialog(this);
    }
}
#endif