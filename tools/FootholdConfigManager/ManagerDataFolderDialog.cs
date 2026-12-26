namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    internal sealed class ManagerDataFolderDialog : Form
    {
        private readonly TextBox _destination;
        private readonly Label _status;
        private readonly Button _apply;
        private readonly string? _current;
        private readonly int _zoom;
        private readonly Font _bodyFont;
        private readonly Font _labelFont;
        private readonly Font _titleFont;
        internal ManagerDataLocation.Change? Selection { get; private set; }

        internal ManagerDataFolderDialog(string? current, MainForm? owner = null)
        {
            _current = current;
            _zoom = owner?._uiZoomPercent ?? 100;
            _bodyFont = new Font("Segoe UI", owner?.GetConfigValueFont(2.1f).SizeInPoints ?? 12.5f);
            _labelFont = new Font(_bodyFont, FontStyle.Bold);
            _titleFont = new Font(_bodyFont.FontFamily, _bodyFont.SizeInPoints * 1.2f, FontStyle.Bold);
            Font = _bodyFont;
            Text = ManagerLocalization.Translate("Change Manager Data Folder");
            StartPosition = current is null ? FormStartPosition.CenterScreen : FormStartPosition.CenterParent;
            FormBorderStyle = FormBorderStyle.None;
            ShowInTaskbar = current is null;
            AutoScaleMode = AutoScaleMode.Dpi;
            AutoSize = true;
            AutoSizeMode = AutoSizeMode.GrowAndShrink;
            BackColor = BorderColor;
            ForeColor = PrimaryTextColor;
            Padding = new Padding(1);

            var window = MakeColumn(ScaleSize(620));
            window.BackColor = EditorBackground;
            Controls.Add(window);
            var header = MakeColumn(ScaleSize(598), new Padding(ScaleSize(11), ScaleSize(9), ScaleSize(11), ScaleSize(9)));
            header.ColumnCount = 2;
            header.ColumnStyles[0].SizeType = SizeType.Percent;
            header.ColumnStyles[0].Width = 100;
            header.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
            var title = MakeLabel(Text, _titleFont);
            title.Anchor = AnchorStyles.Left;
            title.Margin = Padding.Empty;
            header.Controls.Add(title, 0, 0);
            var close = MakeButton("×", () => DialogResult = DialogResult.Cancel);
            close.AccessibleName = ManagerLocalization.Translate("Close");
            close.AutoSize = false;
            close.Size = new Size(ScaleSize(40), ScaleSize(34));
            close.MinimumSize = close.Size;
            close.BackColor = EditorBackground;
            close.FlatAppearance.BorderSize = 0;
            close.TabStop = false;
            header.Controls.Add(close, 1, 0);
            header.MouseDown += DragFromHeader;
            title.MouseDown += DragFromHeader;
            window.Controls.Add(header);
            window.Controls.Add(MakeDivider());

            var body = MakeColumn(ScaleSize(596), new Padding(ScaleSize(12), ScaleSize(15), ScaleSize(12), ScaleSize(14)));
            window.Controls.Add(body);
            if (current is not null)
            {
                var currentLabel = ManagerLocalization.Translate("Current Manager data folder");
                body.Controls.Add(MakeFieldLabel(currentLabel));
                body.Controls.Add(MakePathField(new TextBox { Text = current, ReadOnly = true, AccessibleName = currentLabel }));
            }

            var label = MakeFieldLabel(current is null
                ? ManagerLocalization.Translate("Existing Manager data folder")
                : ManagerLocalization.Translate("New Manager data folder"));
            if (current is not null) label.Margin = new Padding(0, ScaleSize(14), 0, ScaleSize(5));
            body.Controls.Add(label);
            _destination = new TextBox { AccessibleName = label.Text };
            body.Controls.Add(MakePathField(_destination));

            var locationActions = MakeActions(FlowDirection.LeftToRight);
            locationActions.Margin = new Padding(0, ScaleSize(12), 0, 0);
            var browse = new ToolbarIconButton(ToolbarIconKind.Open) { Text = ManagerLocalization.Translate("Choose Folder…"), Font = Font };
            StyleToolbarIconButton(browse);
            browse.NormalBorderColor = ControlBorderColor;
            browse.BackColor = EditorBackground;
            browse.Size = new Size(TextRenderer.MeasureText(browse.Text, Font).Width + ScaleSize(45), ActionHeight);
            browse.Margin = new Padding(0, 0, ScaleSize(8), 0);
            browse.Click += (_, _) => Browse();
            locationActions.Controls.Add(browse);
            var useDefault = MakeButton(ManagerLocalization.Translate("Use Windows Default"), () => _destination.Text = ManagerDataLocation.DefaultDirectory);
            locationActions.Controls.Add(useDefault);
            body.Controls.Add(locationActions);

            _status = MakeLabel(FolderHint);
            _status.ForeColor = HelpTextColor;
            _status.Margin = new Padding(0, ScaleSize(13), 0, 0);
            body.Controls.Add(_status);

            window.Controls.Add(MakeDivider());
            var actions = MakeActions(FlowDirection.RightToLeft);
            actions.Padding = new Padding(ScaleSize(12), ScaleSize(10), ScaleSize(12), ScaleSize(10));
            window.Controls.Add(actions);
            _apply = MakeButton(current is null
                ? ManagerLocalization.Translate("Use Existing Folder")
                : ManagerLocalization.Translate("Copy and Use on Restart"), Confirm);
            _apply.BackColor = SelectionBackground;
            _apply.FlatAppearance.BorderColor = InteractionHoverColor;
            actions.Controls.Add(_apply);
            var cancel = MakeButton(ManagerLocalization.Translate("Cancel"), () => DialogResult = DialogResult.Cancel);
            cancel.Margin = new Padding(0, 0, ScaleSize(8), 0);
            actions.Controls.Add(cancel);
            AcceptButton = _apply;
            CancelButton = cancel;

            _destination.TextChanged += (_, _) => UpdateDestinationState();
            _destination.Text = ManagerDataLocation.DefaultDirectory;
            UpdateDestinationState();
            ActiveControl = browse;
        }

        private string FolderHint => _current is null
            ? ManagerLocalization.Translate("Choose a folder that already contains your Manager settings.")
            : ManagerLocalization.Translate("The Manager will copy its data to an empty destination. The original folder and external DCS configs stay where they are.");

        private void UpdateDestinationState()
        {
            var path = _destination.Text.Trim();
            var same = IsCurrentDestination(path);
            _status.Text = same ? ManagerLocalization.Translate("The Manager is already using this folder.") : FolderHint;
            _apply.Enabled = Path.IsPathFullyQualified(path) && !same;
        }

        private bool IsCurrentDestination(string destination)
        {
            if (_current is null || !Path.IsPathFullyQualified(destination)) return false;
            var path = Path.TrimEndingDirectorySeparator(destination.Replace('/', Path.DirectorySeparatorChar));
            var active = Path.TrimEndingDirectorySeparator(_current);
            if (!PathsEqual(path, active)) return false;
            return ManagerDataLocation.SelectedDirectory is null || !PathsEqual(path, ManagerDataLocation.DefaultDirectory);
        }

        private void DragFromHeader(object? sender, MouseEventArgs args)
        {
            if (args.Button != MouseButtons.Left || sender is not Control header) return;
            header.Capture = false;
            SendZoomRedrawMessage(Handle, 0x00A1, new IntPtr(2), IntPtr.Zero);
        }

        protected override void OnSizeChanged(EventArgs e)
        {
            base.OnSizeChanged(e);
            if (Width < 2 || Height < 2) return;
            using var outline = ConfigSearchSurface.RoundedRectangle(new RectangleF(0, 0, Width, Height), ScaleSize(7));
            var previous = Region;
            Region = new Region(outline);
            previous?.Dispose();
        }

        protected override void Dispose(bool disposing)
        {
            base.Dispose(disposing);
            if (!disposing) return;
            _titleFont.Dispose();
            _labelFont.Dispose();
            _bodyFont.Dispose();
        }

        private void Browse()
        {
            using var dialog = new FolderBrowserDialog
            {
                Description = ManagerLocalization.Translate("Select a folder for the Manager data"),
                UseDescriptionForTitle = true,
                ShowNewFolderButton = true,
            };
            var current = _destination.Text.Trim();
            if (Directory.Exists(current)) dialog.SelectedPath = current;
            if (dialog.ShowDialog(this) != DialogResult.OK) return;
            _destination.Text = ManagerDataLocation.DestinationFor(dialog.SelectedPath);
            _destination.Focus();
        }

        private void Confirm()
        {
            try
            {
                var destination = ManagerDataLocation.DestinationFor(_destination.Text);
                _destination.Text = destination;
                var useDefault = destination.Equals(ManagerDataLocation.DefaultDirectory, StringComparison.OrdinalIgnoreCase);
                var same = destination.Equals(_current, StringComparison.OrdinalIgnoreCase);
                if (IsCurrentDestination(destination))
                {
                    _status.Text = ManagerLocalization.Translate("The Manager is already using this folder.");
                    return;
                }

                var kind = ManagerDataLocation.Inspect(destination);
                if (!same && kind == ManagerDataLocation.DestinationKind.OtherFiles)
                {
                    _status.Text = ManagerLocalization.Translate("This folder contains other files. Choose an empty folder.");
                    return;
                }
                var existing = kind == ManagerDataLocation.DestinationKind.ManagerData;
                if (_current is null)
                {
                    if (!existing)
                    {
                        _status.Text = ManagerLocalization.Translate("No Manager settings were found in this folder.");
                        return;
                    }
                    Selection = new(destination, useDefault, true, false);
                    DialogResult = DialogResult.OK;
                    return;
                }

                using var review = new ManagerDialog(_zoom)
                {
                    Text = Text, Font = Font, StartPosition = FormStartPosition.CenterParent,
                    FormBorderStyle = FormBorderStyle.FixedDialog, ShowInTaskbar = false,
                    MinimizeBox = false, MaximizeBox = false, AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink,
                    BackColor = BackColor, ForeColor = ForeColor,
                };
                var layout = new TableLayoutPanel { AutoSize = true, Dock = DockStyle.Fill, Padding = new Padding(ScaleSize(16)), ColumnCount = 1 };
                layout.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, ScaleSize(560)));
                layout.Controls.Add(MakeLabel(same ? ManagerLocalization.Translate("Use the Windows default location?") : existing
                    ? ManagerLocalization.Translate("This folder already contains Manager data. Use its settings and keep both copies?")
                    : ManagerLocalization.Translate("Copy the Manager data to this folder?")));
                layout.Controls.Add(MakePathField(new TextBox { Text = destination, ReadOnly = true, AccessibleName = ManagerLocalization.Translate("New Manager data folder") }));
                layout.Controls.Add(MakeLabel(ManagerLocalization.Translate("The selected folder takes effect after the Manager closes and starts again.")));
                var buttons = MakeActions(FlowDirection.RightToLeft);
                var restart = MakeButton(existing || same ? ManagerLocalization.Translate("Use Folder and Restart")
                    : ManagerLocalization.Translate("Copy and Restart"), () => review.DialogResult = DialogResult.Yes);
                var later = MakeButton(ManagerLocalization.Translate("Restart Later"), () => review.DialogResult = DialogResult.No);
                var back = MakeButton(ManagerLocalization.Translate("Back"), () => review.DialogResult = DialogResult.Cancel);
                back.Name = "DataFolderBack";
                SizeNavigationButton(back, Font, _zoom / 100f);
                back.Height = ActionHeight;
                buttons.Controls.AddRange([restart, later, back]);
                layout.Controls.Add(buttons);
                review.Controls.Add(layout);
                review.AcceptButton = restart;
                review.CancelButton = back;
                ApplyThemeToControl(review, restyleButtons: true);
                var result = review.ShowDialog(this);
                if (result is not (DialogResult.Yes or DialogResult.No)) return;
                Selection = new(destination, useDefault, !same && existing, result == DialogResult.Yes);
                DialogResult = DialogResult.OK;
            }
            catch (Exception error) when (ManagerDataLocation.IsFolderError(error))
            {
                _status.Text = error.Message;
            }
        }

        private int ScaleSize(int pixels) => Math.Max(1, pixels * _zoom / 100);
        private int ActionHeight => ManagerActionHeight(_zoom / 100f, Font);

        private TableLayoutPanel MakeColumn(int width, Padding padding = default)
        {
            var panel = new TableLayoutPanel
            {
                AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink, Dock = DockStyle.Fill,
                ColumnCount = 1, BackColor = EditorBackground, Margin = Padding.Empty, Padding = padding,
            };
            panel.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, width));
            return panel;
        }

        private Panel MakeDivider() => new()
        {
            BackColor = BorderColor, Height = 1, Margin = Padding.Empty, Dock = DockStyle.Top,
        };

        private Label MakeFieldLabel(string text)
        {
            var label = MakeLabel(text, _labelFont);
            label.Margin = new Padding(0, 0, 0, ScaleSize(5));
            return label;
        }

        private Label MakeLabel(string text, Font? font = null) => new()
        {
            Text = text, AutoSize = true, MaximumSize = new Size(ScaleSize(596), 0), Font = font ?? Font,
            Margin = Padding.Empty, ForeColor = PrimaryTextColor,
        };

        private Control MakePathField(TextBox input)
        {
            input.Font = Font;
            var frame = new ConfigSearchSurface(input, isSearch: false, trackInputHover: !input.ReadOnly)
            {
                Height = Math.Max(ScaleSize(38), input.Font.Height + ScaleSize(10)),
                Dock = DockStyle.Top, Margin = Padding.Empty,
            };
            frame.ApplyMetrics(ScaleSize(9), 0, 0, 0, ScaleSize(4));
            frame.ApplyPalette(MainBackground, ControlBorderColor, InteractionHoverColor, HelpTextColor, HeaderBackground);
            return frame;
        }

        private static FlowLayoutPanel MakeActions(FlowDirection direction) => new()
        {
            FlowDirection = direction, AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink,
            Dock = DockStyle.Fill, Margin = Padding.Empty, BackColor = EditorBackground,
        };

        private Button MakeButton(string text, Action action)
        {
            var button = new PreviewButton { Text = text, UseMnemonic = false };
            button.Font = Font;
            button.Padding = new Padding(ScaleSize(10), 0, ScaleSize(10), 0);
            button.Margin = Padding.Empty;
            button.Size = new Size(TextRenderer.MeasureText(text, Font).Width + ScaleSize(22), ActionHeight);
            button.Click += (_, _) => action();
            StyleButton(button);
            return button;
        }
    }
}
