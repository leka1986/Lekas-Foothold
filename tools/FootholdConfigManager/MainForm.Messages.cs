// Route existing and future Manager prompts through the same desktop controls.
global using MessageBox = FootholdConfigManager.MainForm.ManagerMessageBox;
using NativeMessageBox = System.Windows.Forms.MessageBox;

namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    internal static class ManagerMessageBox
    {
        // Startup failures and standalone updater processes have no Manager window or palette.
        internal static DialogResult Show(string text, string caption, MessageBoxButtons buttons, MessageBoxIcon icon,
            MessageBoxDefaultButton defaultButton = MessageBoxDefaultButton.Button1) =>
            NativeMessageBox.Show(text, caption, buttons, icon, defaultButton);

        internal static DialogResult Show(IWin32Window owner, string text, string caption, MessageBoxButtons buttons = MessageBoxButtons.OK,
            MessageBoxIcon icon = MessageBoxIcon.None, MessageBoxDefaultButton defaultButton = MessageBoxDefaultButton.Button1)
        {
            var window = (owner as Control)?.FindForm();
            while (window is not null && window is not MainForm) window = window.Owner;
            if (window is not MainForm manager || manager.IsDisposed || manager.InvokeRequired || SystemInformation.HighContrast)
                return NativeMessageBox.Show(owner, text, caption, buttons, icon, defaultButton);

            DialogResult[] choices = buttons switch
            {
                MessageBoxButtons.OK => [DialogResult.OK],
                MessageBoxButtons.OKCancel => [DialogResult.OK, DialogResult.Cancel],
                MessageBoxButtons.YesNo => [DialogResult.Yes, DialogResult.No],
                MessageBoxButtons.YesNoCancel => [DialogResult.Yes, DialogResult.No, DialogResult.Cancel],
                _ => []
            };
            if (choices.Length == 0) return NativeMessageBox.Show(owner, text, caption, buttons, icon, defaultButton);
            var focus = defaultButton switch
            {
                MessageBoxDefaultButton.Button2 => 1,
                MessageBoxDefaultButton.Button3 => 2,
                _ => 0
            };
            using var dialog = manager.CreateManagerPrompt(caption, text, icon, choices, focus);
            var answer = dialog.ShowDialog(owner);
            return choices.Length == 1 ? DialogResult.OK : answer;
        }
    }

    private Form CreateManagerPrompt(string caption, string message, MessageBoxIcon icon, DialogResult[] choices, int focus)
    {
        var font = GetConfigValueFont(.6f);
        var area = Screen.FromControl(this).WorkingArea;
        int inset = Zoomed(20), gap = Zoomed(12);
        var dialog = new Form
        {
            Name = "ManagerPrompt", Text = caption, Font = font, AutoScaleMode = AutoScaleMode.None,
            StartPosition = FormStartPosition.CenterParent, FormBorderStyle = FormBorderStyle.FixedDialog,
            MaximizeBox = false, MinimizeBox = false, ShowInTaskbar = false, KeyPreview = true,
            ControlBox = choices.Contains(DialogResult.Cancel) || choices.Length == 1
        };
        var body = new TableLayoutPanel
        {
            Dock = DockStyle.Fill, ColumnCount = 2, RowCount = 2, Padding = new Padding(inset)
        };
        body.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
        body.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        body.RowStyles.Add(new RowStyle(SizeType.Percent, 100));
        body.RowStyles.Add(new RowStyle(SizeType.AutoSize));
        dialog.Controls.Add(body);
        var symbol = icon switch
        {
            MessageBoxIcon.Error => SystemIcons.Error,
            MessageBoxIcon.Warning => SystemIcons.Warning,
            MessageBoxIcon.Question => SystemIcons.Question,
            _ => SystemIcons.Information
        };
        var picture = new PictureBox { Size = symbol.Size, Margin = new Padding(0, 0, gap, 0), Image = icon == MessageBoxIcon.None ? null : symbol.ToBitmap(), Visible = icon != MessageBoxIcon.None };
        picture.Disposed += (_, _) => picture.Image?.Dispose();
        body.Controls.Add(picture, 0, 0);
        var actions = new FlowLayoutPanel { Dock = DockStyle.Fill, AutoSize = true, FlowDirection = FlowDirection.RightToLeft,
            WrapContents = true, Margin = new Padding(0, inset, 0, 0) };
        body.Controls.Add(actions, 0, 1);
        body.SetColumnSpan(actions, 2);
        for (int i = choices.Length - 1; i >= 0; i--)
        {
            var action = MakeImportDialogButton(ManagerLocalization.Translate(choices[i].ToString()));
            action.Name = "ManagerPrompt" + choices[i];
            action.DialogResult = choices[i];
            action.Margin = new Padding(gap, 0, 0, 0);
            actions.Controls.Add(action);
            if (i == focus) dialog.AcceptButton = action;
            if (choices[i] == DialogResult.Cancel || choices.Length == 1) dialog.CancelButton = action;
        }

        int width = Math.Min(Zoomed(720), area.Width - 2 * inset);
        int textWidth = width - 2 * inset - picture.Width - gap;
        var flags = TextFormatFlags.WordBreak | TextFormatFlags.NoPrefix | TextFormatFlags.TextBoxControl;
        var measured = TextRenderer.MeasureText(message, font, new Size(textWidth, int.MaxValue), flags);
        var height = Math.Max(picture.Height, measured.Height + gap);
        var limit = Math.Max(font.Height * 3, Math.Min(area.Height / 2, Zoomed(420)));
        if (height > limit || measured.Width > textWidth)
        {
            var detail = new RichTextBox { Name = "ManagerPromptMessage", ReadOnly = true, DetectUrls = false,
                BorderStyle = BorderStyle.None, ScrollBars = RichTextBoxScrollBars.Vertical, WordWrap = true,
                TabStop = false, Text = message, Dock = DockStyle.Fill, Margin = Padding.Empty };
            PopupScrollbarWindow.AttachToDialogControl(detail);
            body.Controls.Add(detail, 1, 0);
            height = limit;
        }
        else
            body.Controls.Add(new Label { Name = "ManagerPromptMessage", Text = message, UseMnemonic = false,
                Dock = DockStyle.Fill, Margin = Padding.Empty, TextAlign = ContentAlignment.MiddleLeft }, 1, 0);
        dialog.ClientSize = new Size(width, height + inset * 3 + actions.GetPreferredSize(new Size(width - 2 * inset, 0)).Height);
        ApplyDialogChrome(dialog);
        dialog.ActiveControl = (Control)dialog.AcceptButton!;
        dialog.KeyDown += (_, args) =>
        {
            if (args.KeyData != (Keys.Control | Keys.C)) return;
            if (dialog.ActiveControl is RichTextBox { SelectionLength: > 0 }) return;
            try { Clipboard.SetText(caption + Environment.NewLine + message); }
            catch (System.Runtime.InteropServices.ExternalException) { System.Media.SystemSounds.Beep.Play(); }
            args.SuppressKeyPress = true;
        };
        return dialog;
    }
}
