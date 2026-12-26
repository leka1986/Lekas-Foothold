global using OpenFileDialog = FootholdConfigManager.MainForm.ManagerOpenPicker;
global using SaveFileDialog = FootholdConfigManager.MainForm.ManagerSavePicker;
global using FolderBrowserDialog = FootholdConfigManager.MainForm.ManagerFolderPicker;
using System.IO.Enumeration;

namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    internal sealed class ManagerOpenPicker() : ManagerFilePicker(PickerKind.Open) { }
    internal sealed class ManagerSavePicker() : ManagerFilePicker(PickerKind.Save) { }
    internal sealed class ManagerFolderPicker() : ManagerFilePicker(PickerKind.Folder) { }

    internal enum PickerKind { Open, Save, Folder }

    internal abstract class ManagerFilePicker(PickerKind kind) : IDisposable
    {
        private readonly record struct FileType(string Label, string[] Patterns)
        {
            public override string ToString() => Label;
        }

        private readonly record struct Entry(string Path, bool IsDirectory)
        {
            internal string Name => System.IO.Path.GetFileName(Path);
        }

        public string Title { get; set; } = "";
        public string Description { get; set; } = "";
        public string? InitialDirectory { get; set; }
        public string SelectedPath { get; set; } = "";
        public string FileName { get; set; } = "";
        public string[] FileNames { get; private set; } = [];
        public string Filter { get; set; } = "";
        public int FilterIndex { get; set; } = 1;
        public string DefaultExt { get; set; } = "";
        public bool AddExtension { get; set; } = true;
        public bool CheckFileExists { get; set; } = kind == PickerKind.Open;
        public bool CheckPathExists { get; set; } = true;
        public bool OverwritePrompt { get; set; } = true;
        public bool Multiselect { get; set; }
        public bool ShowNewFolderButton { get; set; } = true;
        public bool UseDescriptionForTitle { get; set; }
        public Environment.SpecialFolder RootFolder { get; set; } = Environment.SpecialFolder.Desktop;

        public void Dispose() { }

        public DialogResult ShowDialog(IWin32Window? owner = null) =>
            RunManagerDialog(owner, ShowPicker);

        private DialogResult ShowPicker(ManagerDialogContext context, IWin32Window? owner)
        {
            var area = context.WorkingArea(owner);
            var folderMode = kind == PickerKind.Folder;
            var canSelectMultiple = kind == PickerKind.Open && Multiselect;
            var title = string.IsNullOrWhiteSpace(Title)
                ? UseDescriptionForTitle && !string.IsNullOrWhiteSpace(Description) ? Description
                    : ManagerLocalization.Translate(kind switch { PickerKind.Save => "Save file", PickerKind.Folder => "Choose folder", _ => "Open file" })
                : Title;
            using var dialog = new ManagerDialog(context.Zoom)
            {
                Name = "ManagerFilePicker", Text = title, Font = context.Font,
                StartPosition = owner is null ? FormStartPosition.CenterScreen : FormStartPosition.CenterParent,
                MinimizeBox = false, MaximizeBox = false, ShowInTaskbar = false, AutoScaleMode = AutoScaleMode.None,
                ClientSize = new Size(Math.Min(context.Pixels(920), area.Width - context.Pixels(32)),
                    Math.Min(context.Pixels(620), area.Height - context.Pixels(64)))
            };
            var panel = new TableLayoutPanel
            {
                Dock = DockStyle.Fill, ColumnCount = 1, RowCount = 0, Padding = new Padding(context.Pixels(16))
            };
            panel.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
            dialog.Controls.Add(panel);
            var files = new ListView
            {
                Name = "ManagerPickerEntries", Dock = DockStyle.Fill, View = View.Details,
                FullRowSelect = true, MultiSelect = canSelectMultiple, HideSelection = false,
                HeaderStyle = ColumnHeaderStyle.Nonclickable, AccessibleName = ManagerLocalization.Translate("Files and folders")
            };
            files.Columns.Add(ManagerLocalization.Translate("Name"), context.Pixels(560));
            files.Columns.Add(ManagerLocalization.Translate("Kind"), context.Pixels(135));
            void FitColumns()
            {
                var nameWidth = Math.Max(context.Pixels(100), files.ClientRectangle.Width - context.Pixels(135));
                if (files.Columns[0].Width != nameWidth) files.Columns[0].Width = nameWidth;
                if (files.IsHandleCreated) files.AutoResizeColumn(1, ColumnHeaderAutoResizeStyle.HeaderSize);
            }
            files.ClientSizeChanged += (_, _) => FitColumns();
            var path = new TextBox { Name = "ManagerPickerLocation", Dock = DockStyle.Fill,
                AccessibleName = ManagerLocalization.Translate("Folder path") };
            var name = new TextBox { Name = "ManagerPickerName", Dock = DockStyle.Fill,
                AccessibleName = ManagerLocalization.Translate("File name") };
            var status = new Label { Name = "ManagerPickerStatus", AutoEllipsis = true, Dock = DockStyle.Fill,
                AccessibleName = ManagerLocalization.Translate("File picker status") };
            var filters = new ComboBox { Name = "ManagerPickerFileType", Dock = DockStyle.Fill,
                DropDownStyle = ComboBoxStyle.DropDownList, AccessibleName = ManagerLocalization.Translate("File type") };
            filters.Items.AddRange(FileTypes().Cast<object>().ToArray());
            filters.SelectedIndex = Math.Clamp(FilterIndex - 1, 0, filters.Items.Count - 1);
            var places = new ComboBox { Dock = DockStyle.Fill, DropDownStyle = ComboBoxStyle.DropDownList,
                AccessibleName = ManagerLocalization.Translate("Places") };
            var home = Environment.GetFolderPath(Environment.SpecialFolder.UserProfile);
            var rootFolder = Environment.GetFolderPath(RootFolder);
            places.Items.Add(ManagerLocalization.Translate("Choose a location"));
            places.Items.AddRange(new[] { home, rootFolder, Path.Combine(home, "Downloads") }
                .Concat(DriveInfo.GetDrives().Select(drive => drive.Name)).Where(value => value.Length > 0)
                .Distinct(StringComparer.OrdinalIgnoreCase).Cast<object>().ToArray());
            places.SelectedIndex = 0;
            using var locationTip = new EditorHelpToolTip();
            var back = Action("Back");
            var up = Action("Up");
            var go = Action("Go");
            var refresh = Action("Refresh");
            var newFolder = Action("New folder");
            var choose = Action(kind switch { PickerKind.Folder => "Select folder", PickerKind.Save => "Save", _ => "Open" });
            var cancel = Action("Cancel");
            cancel.DialogResult = DialogResult.Cancel;
            dialog.CancelButton = cancel;
            dialog.AcceptButton = choose;
            choose.Enabled = false;
            var history = new Stack<string>();
            var current = "";
            var filling = false;
            CancellationTokenSource? enumeration = null;
            string[] selectedFiles = [];
            var initialFile = FileName;
            name.Text = string.IsNullOrWhiteSpace(initialFile) ? "" : Path.GetFileName(initialFile);
            var initial = folderMode ? SelectedPath : Path.IsPathFullyQualified(initialFile)
                ? Path.GetDirectoryName(initialFile) : InitialDirectory;
            initial = new[] { initial, InitialDirectory, rootFolder, home, Path.GetPathRoot(AppContext.BaseDirectory) }
                .First(Directory.Exists);

            if (folderMode && !string.IsNullOrWhiteSpace(Description) && !UseDescriptionForTitle)
                Add(new Label { Text = Description, AutoSize = true, Dock = DockStyle.Fill, UseMnemonic = false });
            var toolbar = Flow(FlowDirection.LeftToRight, back, up, refresh);
            if (kind == PickerKind.Save || folderMode && ShowNewFolderButton) toolbar.Controls.Add(newFolder);
            Add(toolbar);
            Add(Field("Places", places));
            Add(Field("Folder", path, go));
            Add(files, fill: true);
            if (!folderMode)
            {
                Add(Field("File name", name));
                Add(Field("File type", filters));
            }
            Add(status);
            Add(Flow(FlowDirection.RightToLeft, cancel, choose));

            back.Click += async (_, _) =>
            {
                if (history.TryPeek(out var destination) && await Navigate(destination, remember: false)) history.Pop();
                back.Enabled = history.Count != 0;
            };
            up.Click += async (_, _) =>
            {
                var parent = Parent();
                if (parent is not null) await Navigate(parent);
            };
            refresh.Click += async (_, _) => await Navigate(current, remember: false);
            go.Click += async (_, _) => await Navigate(path.Text);
            path.Enter += (_, _) => dialog.AcceptButton = go;
            path.Leave += (_, _) => dialog.AcceptButton = choose;
            places.SelectionChangeCommitted += async (_, _) =>
            {
                if (places.SelectedIndex > 0 && places.SelectedItem is string place) await Navigate(place);
            };
            filters.SelectionChangeCommitted += async (_, _) => await Navigate(current, remember: false);
            newFolder.Click += async (_, _) =>
            {
                if (current.Length == 0) return;
                var folderName = PromptForFolderName();
                if (folderName is null) return;
                try
                {
                    if (folderName is "." or ".." || folderName.IndexOfAny(Path.GetInvalidFileNameChars()) >= 0)
                        throw new IOException(ManagerLocalization.Translate("Enter a folder name without a path."));
                    var destination = Path.Combine(current, folderName);
                    Directory.CreateDirectory(destination);
                    await Navigate(destination);
                }
                catch (Exception error) when (PathError(error)) { status.Text = error.Message; }
            };
            name.TextChanged += (_, _) => { if (!filling) selectedFiles = []; };
            files.SelectedIndexChanged += (_, _) =>
            {
                if (folderMode || filling) return;
                selectedFiles = files.SelectedItems.Cast<ListViewItem>().Select(row => (Entry)row.Tag!)
                    .Where(entry => !entry.IsDirectory).Select(entry => entry.Path).ToArray();
                if (selectedFiles.Length == 0) return;
                filling = true;
                name.Text = selectedFiles.Length == 1 ? Path.GetFileName(selectedFiles[0])
                    : string.Join(" ", selectedFiles.Select(file => "\"" + Path.GetFileName(file) + "\""));
                filling = false;
            };
            files.ItemActivate += async (_, _) =>
            {
                if (files.SelectedItems.Count == 1 && files.SelectedItems[0].Tag is Entry { IsDirectory: true } entry)
                    await Navigate(entry.Path);
                else choose.PerformClick();
            };
            choose.Click += async (_, _) =>
            {
                try
                {
                    if (folderMode)
                    {
                        var selected = !string.Equals(path.Text.Trim(), current, StringComparison.OrdinalIgnoreCase)
                            ? Path.GetFullPath(Environment.ExpandEnvironmentVariables(path.Text.Trim().Trim('"')), current)
                            : files.SelectedItems.Count == 1 && files.SelectedItems[0].Tag is Entry entry ? entry.Path : current;
                        if (!Directory.Exists(selected)) throw new DirectoryNotFoundException(ManagerLocalization.Translate("Choose an existing folder."));
                        SelectedPath = selected;
                    }
                    else
                    {
                        var typed = name.Text.Trim();
                        if (selectedFiles.Length == 0 && typed.Length == 0)
                        {
                            if (files.SelectedItems.Count == 1 && files.SelectedItems[0].Tag is Entry { IsDirectory: true } entry)
                                await Navigate(entry.Path);
                            else status.Text = ManagerLocalization.Translate("Choose a file or enter a filename.");
                            return;
                        }

                        var paths = selectedFiles.Length != 0 ? selectedFiles : [Path.GetFullPath(typed, current)];
                        if (paths.Length == 1 && Directory.Exists(paths[0])) { await Navigate(paths[0]); return; }
                        for (var index = 0; index < paths.Length; index++)
                        {
                            var candidate = WithExtension(paths[index]);
                            if (CheckPathExists && !Directory.Exists(Path.GetDirectoryName(candidate)))
                                throw new DirectoryNotFoundException(ManagerLocalization.Translate("The folder does not exist."));
                            if (CheckFileExists && !File.Exists(candidate))
                                throw new FileNotFoundException(ManagerLocalization.Translate("The selected file does not exist."));
                            paths[index] = candidate;
                        }
                        if (kind == PickerKind.Save && OverwritePrompt && File.Exists(paths[0])
                            && MessageBox.Show(dialog, ManagerLocalization.Translate("Replace the existing file {0}?", Path.GetFileName(paths[0])),
                                ManagerLocalization.Translate("Confirm save"), MessageBoxButtons.YesNo, MessageBoxIcon.Warning,
                                MessageBoxDefaultButton.Button2) != DialogResult.Yes) return;
                        FileNames = paths;
                        FileName = paths[0];
                        FilterIndex = filters.SelectedIndex + 1;
                    }
                    dialog.DialogResult = DialogResult.OK;
                }
                catch (Exception error) when (PathError(error)) { status.Text = error.Message; }
            };
            dialog.Shown += async (_, _) => await Navigate(initial!);
            dialog.FormClosed += (_, _) => enumeration?.Cancel();
            context.Apply(dialog);
            return dialog.ShowDialog(owner);

            async Task<bool> Navigate(string destination, bool remember = true)
            {
                enumeration?.Cancel();
                var cancellation = new CancellationTokenSource();
                enumeration = cancellation;
                choose.Enabled = false;
                status.Text = ManagerLocalization.Translate("Reading folder…");
                try
                {
                    if (string.IsNullOrWhiteSpace(destination)) throw new IOException(ManagerLocalization.Translate("Enter a folder path."));
                    var fullPath = Path.GetFullPath(Environment.ExpandEnvironmentVariables(destination.Trim().Trim('"')),
                        current.Length == 0 ? home : current);
                    var filter = (FileType)filters.SelectedItem!;
                    var entries = await Task.Run(() => new DirectoryInfo(fullPath).EnumerateFileSystemInfos()
                        .Select(file =>
                        {
                            cancellation.Token.ThrowIfCancellationRequested();
                            return new Entry(file.FullName, file is DirectoryInfo);
                        })
                        .Where(entry => entry.IsDirectory || !folderMode && filter.Patterns.Any(pattern => Matches(pattern, entry.Name)))
                        .OrderByDescending(entry => entry.IsDirectory).ThenBy(entry => entry.Name, StringComparer.CurrentCultureIgnoreCase)
                        .ToArray(), cancellation.Token);
                    if (cancellation.IsCancellationRequested || dialog.IsDisposed) return false;
                    if (remember && current.Length != 0 && !string.Equals(current, fullPath, StringComparison.OrdinalIgnoreCase))
                        history.Push(current);
                    current = fullPath;
                    path.Text = current;
                    locationTip.SetToolTip(path, current);
                    filling = true;
                    files.BeginUpdate();
                    try
                    {
                        selectedFiles = [];
                        files.Items.Clear();
                        files.Items.AddRange(entries.Select(entry => new ListViewItem([entry.Name, entry.IsDirectory
                            ? ManagerLocalization.Translate("Folder") : ManagerLocalization.Translate("File")]) { Tag = entry }).ToArray());
                    }
                    finally
                    {
                        files.EndUpdate();
                        filling = false;
                    }
                    // The native list has settled its vertical scrollbar after EndUpdate.
                    FitColumns();
                    status.Text = entries.Length == 0 ? ManagerLocalization.Translate("This folder has no matching items.") : "";
                    return true;
                }
                catch (OperationCanceledException) { return false; }
                catch (Exception error) when (PathError(error))
                {
                    if (!dialog.IsDisposed && !cancellation.IsCancellationRequested) status.Text = error.Message;
                    return false;
                }
                finally
                {
                    if (ReferenceEquals(enumeration, cancellation))
                    {
                        enumeration = null;
                        if (!dialog.IsDisposed)
                        {
                            choose.Enabled = refresh.Enabled = current.Length != 0;
                            up.Enabled = Parent() is not null;
                            back.Enabled = history.Count != 0;
                            newFolder.Enabled = current.Length != 0;
                        }
                    }
                    cancellation.Dispose();
                }
            }

            string? Parent() => current.Length == 0 ? null : Directory.GetParent(current)?.FullName;

            string WithExtension(string file)
            {
                if (!AddExtension || Path.HasExtension(file) || File.Exists(file)) return file;
                var extension = DefaultExt.TrimStart('.');
                if (extension.Length == 0 && filters.SelectedItem is FileType type)
                    extension = type.Patterns.FirstOrDefault(pattern => pattern.StartsWith("*.", StringComparison.Ordinal)
                        && pattern.Skip(2).All(ch => ch is not ('*' or '?')))?[2..] ?? "";
                return extension.Length == 0 ? file : file + "." + extension;
            }

            Button Action(string text) => context.Button(ManagerLocalization.Translate(text));

            void Add(Control control, bool fill = false)
            {
                panel.RowStyles.Add(new RowStyle(fill ? SizeType.Percent : SizeType.AutoSize, fill ? 100 : 0));
                panel.Controls.Add(control, 0, panel.RowCount++);
            }

            FlowLayoutPanel Flow(FlowDirection direction, params Button[] buttons)
            {
                var flow = new FlowLayoutPanel { Dock = DockStyle.Fill, FlowDirection = direction,
                    AutoSize = true, WrapContents = true, Margin = Padding.Empty };
                flow.Controls.AddRange(buttons);
                return flow;
            }

            TableLayoutPanel Field(string label, Control field, Button? button = null)
            {
                var row = new TableLayoutPanel { AutoSize = true, Dock = DockStyle.Fill,
                    ColumnCount = button is null ? 2 : 3, RowCount = 1, Margin = Padding.Empty };
                row.ColumnStyles.Add(new ColumnStyle(SizeType.Absolute, context.Pixels(100)));
                row.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
                if (button is not null) row.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
                row.Controls.Add(new Label { Text = ManagerLocalization.Translate(label), Dock = DockStyle.Fill,
                    TextAlign = ContentAlignment.MiddleLeft, AutoSize = true }, 0, 0);
                row.Controls.Add(field, 1, 0);
                if (button is not null) row.Controls.Add(button, 2, 0);
                return row;
            }

            string? PromptForFolderName()
            {
                using var prompt = new ManagerDialog(context.Zoom)
                {
                    Text = ManagerLocalization.Translate("New folder"), Font = context.Font, FormBorderStyle = FormBorderStyle.FixedDialog,
                    ShowInTaskbar = false, MinimizeBox = false, MaximizeBox = false, StartPosition = FormStartPosition.CenterParent,
                    ClientSize = new Size(context.Pixels(440), context.Pixels(132))
                };
                var content = new TableLayoutPanel { Dock = DockStyle.Fill, ColumnCount = 1, RowCount = 2,
                    Padding = new Padding(context.Pixels(12)) };
                content.RowStyles.Add(new RowStyle(SizeType.Percent, 100));
                content.RowStyles.Add(new RowStyle(SizeType.AutoSize));
                var input = new TextBox { Dock = DockStyle.Fill, AccessibleName = ManagerLocalization.Translate("Folder name") };
                var ok = Action("Create folder");
                ok.DialogResult = DialogResult.OK;
                var back = Action("Cancel");
                back.DialogResult = DialogResult.Cancel;
                content.Controls.Add(Field("Folder name", input), 0, 0);
                content.Controls.Add(Flow(FlowDirection.RightToLeft, back, ok), 0, 1);
                prompt.Controls.Add(content);
                prompt.AcceptButton = ok;
                prompt.CancelButton = back;
                ok.Enabled = false;
                input.TextChanged += (_, _) => ok.Enabled = !string.IsNullOrWhiteSpace(input.Text);
                context.Apply(prompt);
                return prompt.ShowDialog(dialog) == DialogResult.OK ? input.Text.Trim() : null;
            }
        }

        private IEnumerable<FileType> FileTypes()
        {
            var parts = Filter.Split('|');
            for (var index = 0; index + 1 < parts.Length; index += 2)
                yield return new FileType(parts[index], parts[index + 1].Split(';', StringSplitOptions.RemoveEmptyEntries | StringSplitOptions.TrimEntries));
            if (parts.Length < 2) yield return new FileType(ManagerLocalization.Translate("All files"), ["*"]);
        }

        private static bool Matches(string pattern, string name) =>
            pattern == "*.*" || FileSystemName.MatchesSimpleExpression(pattern, name, ignoreCase: true);

        private static bool PathError(Exception error) => error is IOException or UnauthorizedAccessException
            or ArgumentException or NotSupportedException or System.Security.SecurityException;
    }
}
