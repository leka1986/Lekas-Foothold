// Route existing and future Manager prompts through the same desktop controls.
global using MessageBox = FootholdConfigManager.MainForm.ManagerMessageBox;

namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    internal static class ManagerMessageBox
    {
        internal static DialogResult Show(string text, string caption, MessageBoxButtons buttons, MessageBoxIcon icon,
            MessageBoxDefaultButton defaultButton = MessageBoxDefaultButton.Button1) =>
            Show(null, text, caption, buttons, icon, defaultButton);

        internal static DialogResult Show(IWin32Window? owner, string text, string caption, MessageBoxButtons buttons = MessageBoxButtons.OK,
            MessageBoxIcon icon = MessageBoxIcon.None, MessageBoxDefaultButton defaultButton = MessageBoxDefaultButton.Button1)
        {
            return RunManagerDialog(owner, (context, actualOwner) =>
            {
                DialogResult[] choices = buttons switch
                {
                    MessageBoxButtons.OKCancel => [DialogResult.OK, DialogResult.Cancel],
                    MessageBoxButtons.YesNo => [DialogResult.Yes, DialogResult.No],
                    MessageBoxButtons.YesNoCancel => [DialogResult.Yes, DialogResult.No, DialogResult.Cancel],
                    MessageBoxButtons.AbortRetryIgnore => [DialogResult.Abort, DialogResult.Retry, DialogResult.Ignore],
                    MessageBoxButtons.RetryCancel => [DialogResult.Retry, DialogResult.Cancel],
                    MessageBoxButtons.CancelTryContinue => [DialogResult.Cancel, DialogResult.TryAgain, DialogResult.Continue],
                    _ => [DialogResult.OK]
                };
                var focus = defaultButton switch
                {
                    MessageBoxDefaultButton.Button2 when choices.Length >= 2 => 1,
                    MessageBoxDefaultButton.Button3 when choices.Length >= 3 => 2,
                    _ => 0
                };
                using var dialog = CreateManagerPrompt(context, actualOwner, caption, text, icon, choices, focus);
                var answer = dialog.ShowDialog(actualOwner);
                return choices.Length == 1 ? choices[0] : answer;
            });
        }
    }

    private Form CreateManagerPrompt(string caption, string message, MessageBoxIcon icon, DialogResult[] choices, int focus) =>
        CreateManagerPrompt(new ManagerDialogContext(this), this, caption, message, icon, choices, focus);

    private static Form CreateManagerPrompt(ManagerDialogContext context, IWin32Window? owner, string caption,
        string message, MessageBoxIcon icon, DialogResult[] choices, int focus)
    {
        var font = context.Font;
        var area = context.WorkingArea(owner);
        int inset = context.Pixels(20), gap = context.Pixels(12);
        var dialog = new ManagerDialog(context.Zoom)
        {
            Name = "ManagerPrompt", Text = caption, Font = font, AutoScaleMode = AutoScaleMode.None,
            StartPosition = owner is null ? FormStartPosition.CenterScreen : FormStartPosition.CenterParent, FormBorderStyle = FormBorderStyle.FixedDialog,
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
            var action = context.Button(ManagerLocalization.Translate(choices[i] == DialogResult.TryAgain ? "Try Again" : choices[i].ToString()));
            action.Name = "ManagerPrompt" + choices[i];
            action.DialogResult = choices[i];
            action.Margin = new Padding(gap, 0, 0, 0);
            actions.Controls.Add(action);
            if (i == focus) dialog.AcceptButton = action;
            if (choices[i] == DialogResult.Cancel || choices.Length == 1) dialog.CancelButton = action;
        }

        int width = Math.Min(context.Pixels(720), area.Width - 2 * inset);
        int textWidth = width - 2 * inset - picture.Width - gap;
        var flags = TextFormatFlags.WordBreak | TextFormatFlags.NoPrefix | TextFormatFlags.TextBoxControl;
        var measured = TextRenderer.MeasureText(message, font, new Size(textWidth, int.MaxValue), flags);
        var height = Math.Max(picture.Height, measured.Height + gap);
        var limit = Math.Max(font.Height * 3, Math.Min(area.Height / 2, context.Pixels(420)));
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
        context.Apply(dialog);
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
