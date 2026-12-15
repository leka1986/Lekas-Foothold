using System.IO;

namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    private (string Host, int Port, string User, string SavedGames, bool UseHttps)? _remoteConnectionDetails;
    private (SavedRemoteInstance Instance, string Path)? _openRemoteInstanceDraft;
    private bool _remoteConfigSaving;
    private static string RemoteDraftsDirectory => Path.Combine(RuntimeSettings.SettingsDirectory, "RemoteDrafts");

    private sealed record RemoteConfigTarget(string Profile, string File, string SavedGames, string? AccountLabel)
    {
        public override string ToString() => AccountLabel is null
            ? $"{Profile}  ·  {File}"
            : $"{Profile}  ·  {File}  ·  {AccountLabel}";
    }

    private async void ShowRemoteInstances() =>
        await OpenRemoteInstancesAsync(_instanceBox.SelectedItem as SavedRemoteInstance);

    private async Task OpenRemoteInstancesAsync(SavedRemoteInstance? savedInstance, bool openSavedDraft = false)
    {
        const int httpsPort = 5986;
        const int httpPort = 5985;
        string? draftToOpen = null;
        SavedRemoteInstance? draftInstance = null;
        var drafts = RemoteDraftsDirectory;
        var valueFont = GetConfigValueFont(2.1f);
        var inputHeight = ManagerDialogActionHeight();
        using var dialog = new ManagerDialog(this, ManagerLocalization.Translate("Remote instances"))
        {
            ShowInTaskbar = false,
            Font = GetConfigValueFont(.6f),
            ClientSize = FittedDialogClientSize(900, 550),
            MinimumSize = FittedDialogMinimumSize(550, 360),
            AutoScaleMode = AutoScaleMode.None
        };
        using var lifetime = new CancellationTokenSource();
        var layout = new TableLayoutPanel
        {
            ColumnCount = 2, RowCount = 8, Dock = DockStyle.Top,
            AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink
        };
        layout.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
        layout.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        for (var row = 0; row < 7; row++) layout.RowStyles.Add(new RowStyle(SizeType.AutoSize));
        layout.RowStyles.Add(new RowStyle(SizeType.Percent, 100));
        var viewport = new Panel { Dock = DockStyle.Fill, AutoScroll = true, Margin = Padding.Empty };
        viewport.Controls.Add(layout);
        PopupScrollbarWindow.AttachToDialogControl(viewport);
        var frames = new List<WeatherInputFrame>();
        var host = AddField("Server address", 0);
        var port = new WheelSafeNumericUpDown
        {
            Minimum = 1, Maximum = 65535, Value = httpsPort, BorderStyle = BorderStyle.None,
            AccessibleName = ManagerLocalization.Translate("WinRM port")
        };
        var portFrame = InputFrame(port);
        portFrame.Dock = DockStyle.None;
        portFrame.Anchor = AnchorStyles.Left;
        var stepperWidth = port.Controls.Cast<Control>().Single(child => child is not TextBox).Width;
        var maximumPortWidth = TextRenderer.MeasureText(port.Maximum.ToString("0"), valueFont).Width;
        portFrame.Width = Math.Max(Zoomed(100), maximumPortWidth + stepperWidth + 2 * portFrame.Inset + Zoomed(10));
        var useHttps = new WeatherCheckBox
        {
            Name = "RemoteUseHttps", Text = ManagerLocalization.Translate("Use HTTPS (verify certificate)"),
            Checked = true, AutoSize = true, Anchor = AnchorStyles.Left, DisabledTextColor = HelpTextColor,
            Margin = new Padding(Zoomed(12), 0, 0, 0)
        };
        var transport = new FlowLayoutPanel { AutoSize = true, Dock = DockStyle.Fill, WrapContents = true };
        transport.Controls.Add(portFrame);
        transport.Controls.Add(useHttps);
        AddRow("WinRM port", transport, 1);
        var user = AddField("Username", 2);
        var password = AddField("Password", 3);
        password.UseSystemPasswordChar = true;
        var remember = new WeatherCheckBox
        {
            Name = "RemoteRememberPassword", Text = ManagerLocalization.Translate("Remember password"),
            AutoSize = true, Anchor = AnchorStyles.Left, DisabledTextColor = HelpTextColor
        };
        layout.Controls.Add(remember, 1, 4);
        var path = AddField("Saved Games (optional)", 5);
        path.PlaceholderText = ManagerLocalization.Translate("Detect automatically");
        var connectionDetails = savedInstance is { } saved
            ? (saved.Host, saved.Port, saved.User, saved.SavedGames, saved.UseHttps)
            : _remoteConnectionDetails;
        if (connectionDetails is { } previous)
        {
            host.Text = previous.Host;
            port.Value = previous.Port;
            user.Text = previous.User;
            path.Text = previous.SavedGames;
            useHttps.Checked = previous.UseHttps;
        }
        var status = new Label
        {
            Text = ConnectionHint(),
            AutoSize = true, Dock = DockStyle.Fill, Margin = new Padding(0, Zoomed(10), 0, Zoomed(7))
        };
        var results = new ListBox { IntegralHeight = false, AccessibleName = ManagerLocalization.Translate("Remote instances") };
        var resultsFrame = FrameManagerList(results);
        resultsFrame.MinimumSize = new Size(0, Zoomed(102));
        layout.Controls.Add(resultsFrame, 0, 7);
        layout.SetColumnSpan(resultsFrame, 2);

        var actions = new FlowLayoutPanel
        {
            AutoSize = true, AutoSizeMode = AutoSizeMode.GrowAndShrink, Dock = DockStyle.Fill,
            FlowDirection = FlowDirection.RightToLeft, WrapContents = true, Margin = Padding.Empty
        };
        var close = MakeButton(ManagerLocalization.Translate("Close"), dialog.Close);
        var discover = MakeButton(ManagerLocalization.Translate("Find instances"), () => { });
        var makeDraft = MakeButton(ManagerLocalization.Translate("Open config draft…"), () => { });
        var addInstanceCaption = ManagerLocalization.Translate("Add selected instance");
        var removeInstanceCaption = ManagerLocalization.Translate("Remove saved instance…");
        var saveInstance = MakeButton(addInstanceCaption, () => { });
        var publish = MakeButton(ManagerLocalization.Translate("Publish config draft…"), () => { });
        var upload = MakeButton(ManagerLocalization.Translate("Upload mission…"), () => { });
        var cancelUpload = MakeButton(ManagerLocalization.Translate("Cancel upload"), () => { });
        cancelUpload.Visible = false;
        saveInstance.Enabled = makeDraft.Enabled = publish.Enabled = upload.Enabled = false;
        foreach (var button in new[] { close, cancelUpload, upload, publish, makeDraft, saveInstance })
        {
            ConfigureRemoteButton(button);
            button.Margin = new Padding(Zoomed(8), Zoomed(10), 0, 0);
            actions.Controls.Add(button);
        }
        var instanceActionWidth = Math.Max(saveInstance.Width, TopToolbarButtonWidth(removeInstanceCaption, 96, saveInstance.Font));
        saveInstance.Size = saveInstance.MinimumSize = new Size(instanceActionWidth, inputHeight);
        var connectionBar = new TableLayoutPanel { ColumnCount = 2, AutoSize = true, Dock = DockStyle.Fill };
        connectionBar.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        connectionBar.ColumnStyles.Add(new ColumnStyle(SizeType.AutoSize));
        ConfigureRemoteButton(discover);
        discover.Anchor = AnchorStyles.Right;
        discover.Margin = new Padding(Zoomed(8), Zoomed(4), 0, Zoomed(7));
        connectionBar.Controls.Add(status, 0, 0);
        connectionBar.Controls.Add(discover, 1, 0);
        layout.Controls.Add(connectionBar, 0, 6);
        layout.SetColumnSpan(connectionBar, 2);
        var dialogLayout = new TableLayoutPanel
        {
            ColumnCount = 1, RowCount = 2, Dock = DockStyle.Fill,
            Padding = new Padding(Zoomed(16)), Margin = Padding.Empty
        };
        dialogLayout.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 100));
        dialogLayout.RowStyles.Add(new RowStyle(SizeType.Percent, 100));
        dialogLayout.RowStyles.Add(new RowStyle(SizeType.AutoSize));
        dialogLayout.Controls.Add(viewport, 0, 0);
        dialogLayout.Controls.Add(actions, 0, 1);
        dialog.Controls.Add(dialogLayout);
        dialog.AcceptButton = discover;
        dialog.CancelButton = close;
        var publishing = false;
        string? authenticatedPassword = null;
        dialog.FormClosing += (_, args) =>
        {
            args.Cancel = publishing;
            if (!publishing) lifetime.Cancel();
        };
        results.SelectedIndexChanged += (_, _) =>
        {
            var target = results.SelectedItem as RemoteConfigTarget;
            UpdateResultActions(target);
            if (target is not null)
                status.Text = ManagerLocalization.Translate("Saved Games folder · {0}", target.SavedGames);
        };
        remember.Checked = savedInstance is not null && RemoteCredentials.Read(CredentialTarget()) is not null;
        remember.CheckedChanged += (_, _) =>
        {
            if (!remember.Enabled) return;
            if (remember.Checked)
            {
                if (authenticatedPassword is { } verified && password.Text == verified)
                    SaveRememberedPassword(verified);
            }
            else if (!RemoteCredentials.Forget(CredentialTarget()))
            {
                status.Text = ManagerLocalization.Translate("Windows could not remove the remembered password.");
                remember.Enabled = false;
                remember.Checked = true;
                remember.Enabled = true;
            }
        };
        host.TextChanged += (_, _) => ResetConnectionTarget(clearTypedPassword: false);
        user.TextChanged += (_, _) => ResetConnectionTarget();
        path.TextChanged += (_, _) => ClearResults();
        port.ValueChanged += (_, _) => ResetConnectionTarget();
        useHttps.CheckedChanged += (_, _) =>
        {
            if (port.Value == (useHttps.Checked ? httpPort : httpsPort))
                port.Value = useHttps.Checked ? httpsPort : httpPort;
            ResetConnectionTarget();
            status.Text = ConnectionHint();
        };
        discover.Click += async (_, _) => await RunOperation("Finding remote instances…", async connection =>
        {
            results.Items.Clear();
            var found = await RemoteWinRm.DiscoverAsync(connection, lifetime.Token);
            if (lifetime.IsCancellationRequested) return;
            RememberAfterConnection(connection);
            _remoteConnectionDetails = (connection.Host, connection.Port, connection.User, connection.SavedGames, connection.UseHttps);
            var showAccount = found.Select(item => item.SavedGames).Distinct(StringComparer.OrdinalIgnoreCase).Skip(1).Any();
            foreach (var item in found)
            {
                var account = showAccount ? Path.GetFileName(Path.GetDirectoryName(item.SavedGames)) : null;
                foreach (var file in item.ConfigFiles)
                    results.Items.Add(new RemoteConfigTarget(item.Name, file, item.SavedGames, account));
            }
            status.Text = ManagerLocalization.Translate(found.Length != 0
                ? "Select a config to open or publish a local draft."
                : connection.SavedGames.Length == 0
                    ? "No Foothold instances found. Specify a Saved Games folder if DCS uses a custom location."
                    : "No Foothold instances found in that Saved Games folder.");
        });
        saveInstance.Click += (_, _) =>
        {
            if (results.SelectedItem is not RemoteConfigTarget target) return;
            var instance = SaveTarget(target);
            var registered = _settings.RemoteInstances.Find(instance.MatchesTarget);
            if (registered is null && !instance.IsValid) return;
            if (registered is not null && !ConfirmRemoveSavedRemoteInstance(dialog, registered)) return;
            if (!TryUpdateSavedRemoteInstance(instance, registered))
            {
                status.Text = ManagerLocalization.Translate("Could not save the Manager settings.");
                return;
            }

            UpdateResultActions(target);
            status.Text = registered is null
                ? ManagerLocalization.Translate("Instance added: {0}", instance)
                : ManagerLocalization.Translate("Instance removed: {0}", registered);
        };
        makeDraft.Click += async (_, _) => await OpenDraftAsync();
        async Task OpenDraftAsync()
        {
            if (results.SelectedItem is not RemoteConfigTarget target) return;
            if (HasChanges() && MessageBox.Show(dialog,
                ManagerLocalization.Translate("Discard unsaved changes and open the remote draft?"),
                dialog.Text, MessageBoxButtons.YesNo, MessageBoxIcon.Warning, MessageBoxDefaultButton.Button2) != DialogResult.Yes)
                return;
            await RunOperation("Downloading remote config…", async connection =>
            {
                var copy = await RemoteWinRm.ReadConfigAsync(connection, target.Profile, target.File, lifetime.Token);
                if (lifetime.IsCancellationRequested) return;
                RememberAfterConnection(connection);
                draftToOpen = RemoteDraft.Create(drafts, connection, target.Profile, target.File, copy);
                draftInstance = _settings.RemoteInstances.Find(SaveTarget(target).MatchesTarget);
                dialog.Close();
            }, target.SavedGames);
        }
        publish.Click += async (_, _) =>
        {
            if (results.SelectedItem is not RemoteConfigTarget target) return;
            using var select = new OpenFileDialog
            {
                Title = publish.Text,
                Filter = ManagerLocalization.Translate("Lua config (*.lua)") + "|*.lua",
                InitialDirectory = Directory.Exists(drafts) ? drafts : GetInitialOpenDirectory(),
                FileName = target.File
            };
            if (_document is { } active && File.Exists(Path.Combine(Path.GetDirectoryName(active.Path)!, "remote-draft.json")))
            {
                select.InitialDirectory = Path.GetDirectoryName(active.Path);
                select.FileName = active.Path;
            }
            if (select.ShowDialog(dialog) != DialogResult.OK) return;
            if (_document is { } open && PathsEqual(select.FileName, open.Path) && HasChanges())
            {
                status.Text = ManagerLocalization.Translate("Save the local draft before publishing it.");
                return;
            }
            if (MessageBox.Show(dialog, ManagerLocalization.Translate("Publish this draft to {0} on {1}?",
                target.Profile, host.Text), publish.Text, MessageBoxButtons.YesNo, MessageBoxIcon.Question,
                MessageBoxDefaultButton.Button2) != DialogResult.Yes) return;
            publishing = true;
            try
            {
                await RunOperation("Publishing remote config…", async connection =>
                {
                    var result = await PublishSavedRemoteDraftAsync(connection, select.FileName, target.Profile,
                        target.File, lifetime.Token);
                    RememberAfterConnection(connection);
                    status.Text = result.Message;
                }, target.SavedGames);
            }
            finally { publishing = false; close.Enabled = true; }
        };
        upload.Click += async (_, _) =>
        {
            if (results.SelectedItem is not RemoteConfigTarget target) return;
            using var select = new OpenFileDialog
            {
                Title = upload.Text,
                Filter = ManagerLocalization.Translate("DCS mission (*.miz)") + "|*.miz"
            };
            if (select.ShowDialog(dialog) != DialogResult.OK) return;
            if (MessageBox.Show(dialog,
                ManagerLocalization.Translate("Upload {0} as a new mission to {1} on {2}?",
                    Path.GetFileName(select.FileName), target.Profile, host.Text),
                upload.Text, MessageBoxButtons.YesNo, MessageBoxIcon.Question, MessageBoxDefaultButton.Button2) != DialogResult.Yes)
                return;
            using var cancel = CancellationTokenSource.CreateLinkedTokenSource(lifetime.Token);
            EventHandler cancelHandler = (_, _) =>
            {
                cancelUpload.Enabled = false;
                status.Text = ManagerLocalization.Translate("Cancelling upload…");
                cancel.Cancel();
            };
            cancelUpload.Click += cancelHandler;
            cancelUpload.Visible = cancelUpload.Enabled = true;
            publishing = true;
            try
            {
                await RunOperation("Uploading mission…", async connection =>
                {
                    RemotePublishResult result;
                    try
                    {
                        result = await RemoteWinRm.InstallMissionAsync(connection, target.Profile, select.FileName, cancel.Token,
                            committing: () =>
                            {
                                cancelUpload.Visible = false;
                                status.Text = ManagerLocalization.Translate("Verifying mission on the server…");
                            });
                    }
                    catch (OperationCanceledException) when (cancel.IsCancellationRequested)
                    {
                        status.Text = ManagerLocalization.Translate("Upload cancelled before the mission was installed.");
                        return;
                    }
                    RememberAfterConnection(connection);
                    status.Text = result.Status == "installed"
                        ? ManagerLocalization.Translate("Mission uploaded and verified on the server.")
                        : ManagerLocalization.Translate(result.Status switch
                        {
                            "exists" => "A mission has that name on the server. Choose a file with a different name.",
                            "corrupt" => "The uploaded mission failed verification.",
                            _ => "The server did not confirm the mission install."
                        });
                }, target.SavedGames);
            }
            finally
            {
                cancelUpload.Click -= cancelHandler;
                cancelUpload.Visible = false;
                publishing = false;
                close.Enabled = true;
            }
        };
        ApplyDialogChrome(dialog);
        dialog.ApplyCaption();
        foreach (var frame in frames) frame.BackColor = InputBackground;
        resultsFrame.BackColor = EditorBackground;
        if (savedInstance is not null)
        {
            results.SelectedIndex = results.Items.Add(new RemoteConfigTarget(
                savedInstance.Profile, savedInstance.File, savedInstance.SavedGames, null));
            dialog.AcceptButton = makeDraft;
            dialog.ActiveControl = password;
            if (openSavedDraft && remember.Checked)
                dialog.Shown += async (_, _) => await OpenDraftAsync();
        }
        var workingArea = Screen.FromControl(this).WorkingArea;
        var preferredSize = dialog.ClientSize;
        var horizontalInsets = dialog.Padding.Horizontal + dialogLayout.Padding.Horizontal;
        var width = Math.Max(preferredSize.Width, Math.Min(workingArea.Width - Zoomed(80),
            actions.GetPreferredSize(Size.Empty).Width + horizontalInsets));
        var contentWidth = Math.Max(1, width - horizontalInsets);
        var fitWidth = new Size(contentWidth, 0);
        var contentHeight = layout.GetPreferredSize(fitWidth).Height + actions.GetPreferredSize(fitWidth).Height
            + (preferredSize.Height - dialogLayout.Height) + dialogLayout.Padding.Vertical + Zoomed(6);
        var height = Math.Max(preferredSize.Height, Math.Min(workingArea.Height - Zoomed(100), contentHeight));
        dialog.ClientSize = new Size(width, height);

        void FillResultsViewport() => layout.MinimumSize = new Size(0, viewport.ClientSize.Height);
        viewport.ClientSizeChanged += (_, _) => FillResultsViewport();
        FillResultsViewport();

        dialog.ShowDialog(this);
        if (draftToOpen is { } savedDraft)
            await RunConfigLoadingAsync((_, token) =>
            {
                token.ThrowIfCancellationRequested();
                var previousDraft = _openRemoteInstanceDraft;
                _openRemoteInstanceDraft = draftInstance is null ? null : (draftInstance, savedDraft);
                if (LoadConfig(savedDraft))
                    SetStatus(ManagerLocalization.Translate(draftInstance is not null
                        ? "Editing {0}. Save sends changes to this remote instance."
                        : "Editing a local draft. Publish it from Remote instances when ready.", draftInstance));
                else
                    _openRemoteInstanceDraft = previousDraft;
                return Task.CompletedTask;
            }, CancellationToken.None, "Opening configuration…");

        SavedRemoteInstance SaveTarget(RemoteConfigTarget target) =>
            new(host.Text.Trim(), decimal.ToInt32(port.Value), useHttps.Checked, user.Text.Trim(),
                target.SavedGames, target.Profile, target.File);

        string CredentialTarget() => RemoteCredentials.Target(host.Text, decimal.ToInt32(port.Value), useHttps.Checked, user.Text);

        void RememberAfterConnection(RemoteNodeConnection connection)
        {
            authenticatedPassword = connection.Password;
            if (remember.Checked) SaveRememberedPassword(connection.Password);
        }

        void SaveRememberedPassword(string secret)
        {
            if (!RemoteCredentials.Remember(CredentialTarget(), secret))
                MessageBox.Show(dialog, ManagerLocalization.Translate("Windows could not remember this password."),
                    dialog.Text, MessageBoxButtons.OK, MessageBoxIcon.Warning);
        }

        void ResetConnectionTarget(bool clearTypedPassword = true)
        {
            authenticatedPassword = null;
            if (clearTypedPassword && password.TextLength > 0) password.Clear();
            if (remember.Checked)
            {
                remember.Enabled = false;
                remember.Checked = false;
                remember.Enabled = true;
            }
            ClearResults();
        }

        void ClearResults()
        {
            results.Items.Clear();
            UpdateResultActions(null);
        }

        void UpdateResultActions(RemoteConfigTarget? target)
        {
            saveInstance.Enabled = makeDraft.Enabled = publish.Enabled = upload.Enabled = target is not null;
            saveInstance.Text = target is not null && _settings.RemoteInstances.Exists(SaveTarget(target).MatchesTarget)
                ? removeInstanceCaption : addInstanceCaption;
            dialog.AcceptButton = savedInstance is not null && target is not null ? makeDraft : discover;
        }

        async Task RunOperation(string progress, Func<RemoteNodeConnection, Task> action, string? discoveredSavedGames = null)
        {
            discover.Enabled = saveInstance.Enabled = makeDraft.Enabled = publish.Enabled = upload.Enabled = false;
            host.Enabled = port.Enabled = useHttps.Enabled = user.Enabled = password.Enabled = remember.Enabled = path.Enabled = results.Enabled = false;
            close.Enabled = !publishing;
            status.Text = ManagerLocalization.Translate(progress);
            try
            {
                var secret = password.TextLength != 0 ? password.Text
                    : remember.Checked ? RemoteCredentials.Read(CredentialTarget()) ?? "" : "";
                var connection = new RemoteNodeConnection(host.Text, decimal.ToInt32(port.Value), user.Text, secret,
                    discoveredSavedGames ?? path.Text.Trim())
                {
                    UseHttps = useHttps.Checked
                };
                await action(connection);
            }
            catch (OperationCanceledException) when (lifetime.IsCancellationRequested) { }
            catch (Exception error) when (IsRemoteOperationError(error))
            {
                if (!lifetime.IsCancellationRequested)
                    status.Text = publishing && error is TimeoutException
                        ? ManagerLocalization.Translate("The server did not confirm the save. Your draft was kept.")
                        : error is System.Text.Json.JsonException or FormatException
                        ? ManagerLocalization.Translate("The remote operation returned invalid data.")
                        : error.Message;
            }
            finally
            {
                if (!lifetime.IsCancellationRequested)
                {
                    host.Enabled = port.Enabled = useHttps.Enabled = user.Enabled = password.Enabled = remember.Enabled = path.Enabled = results.Enabled = true;
                    discover.Enabled = true;
                    UpdateResultActions(results.SelectedItem as RemoteConfigTarget);
                }
            }
        }

        string ConnectionHint() => ManagerLocalization.Translate(useHttps.Checked
            ? "HTTPS uses the server’s DNS name and verifies its certificate."
            : "HTTP accepts an IP address or hostname and uses Windows authentication.");

        TextBox AddField(string text, int row)
        {
            var control = new TextBox
            {
                BorderStyle = BorderStyle.None,
                AccessibleName = ManagerLocalization.Translate(text)
            };
            AddRow(text, InputFrame(control), row);
            return control;
        }

        WeatherInputFrame InputFrame(Control input)
        {
            input.Font = valueFont;
            var frame = new WeatherInputFrame(input, inputHeight)
            {
                Dock = DockStyle.Fill, MinimumSize = new Size(0, inputHeight), Inset = Zoomed(8),
                BorderColor = ControlBorderColor, FocusColor = BrandColor
            };
            frames.Add(frame);
            return frame;
        }

        void AddRow(string text, Control control, int row)
        {
            var label = new Label
            {
                Text = ManagerLocalization.Translate(text), AutoSize = true,
                Anchor = AnchorStyles.Left, Font = ConfigSettingLabelFont
            };
            layout.Controls.Add(label, 0, row);
            layout.Controls.Add(control, 1, row);
        }

        void ConfigureRemoteButton(Button button)
        {
            button.Dock = DockStyle.None;
            button.Font = dialog.Font;
            SizeTopToolbarButton(button, 96, inputHeight);
            button.MinimumSize = button.Size;
            button.EnabledChanged += (_, _) => StyleButton(button);
        }
    }

    private (SavedRemoteInstance Instance, string Path)? FindRememberedRemoteDraft(string path)
    {
        var directory = Path.GetDirectoryName(path);
        if (!Guid.TryParseExact(Path.GetFileName(directory), "N", out _)
            || directory is null || !PathsEqual(Path.GetDirectoryName(directory) ?? "", RemoteDraftsDirectory))
        {
            return null;
        }

        try
        {
            var draft = RemoteDraft.Read(path);
            var matches = _settings.RemoteInstances.Where(draft.MatchesTarget).Take(2).ToArray();
            return matches.Length == 1 ? (matches[0], path) : null;
        }
        catch (Exception error) when (IsRemoteOperationError(error))
        {
            return null;
        }
    }

    private async void SaveActiveConfig() => await SaveActiveConfigAsync();

    private async Task SaveActiveConfigAsync()
    {
        if (_configLoadingOperation || _remoteConfigSaving) return;
        if (_instanceBox.SelectedItem is not SavedRemoteInstance instance)
        {
            SaveConfig();
            return;
        }
        if (_openRemoteInstanceDraft is not { } draft || draft.Instance != instance
            || _document is null || !PathsEqual(_document.Path, draft.Path))
        {
            SetStatus(ManagerLocalization.Translate("Open this remote instance's config before saving to the server."));
            return;
        }

        _remoteConfigSaving = true;
        try
        {
            SaveConfig();
            if (!_lastConfigSaveSucceeded) return;

            var key = RemoteCredentials.Target(instance.Host, instance.Port, instance.UseHttps, instance.User);
            var password = RemoteCredentials.Read(key) ?? PromptForText("Save remote config",
                ManagerLocalization.Translate("Windows password for {0} on {1}", instance.User, instance.Host),
                confirmText: "Save", password: true);
            if (string.IsNullOrEmpty(password))
            {
                SetStatus(ManagerLocalization.Translate("Remote save cancelled. Your local draft was kept."));
                return;
            }

            var connection = new RemoteNodeConnection(instance.Host, instance.Port, instance.User, password, instance.SavedGames)
                { UseHttps = instance.UseHttps };
            (string Message, bool Verified)? result = null;
            var savingStatus = ManagerLocalization.Translate("Saving config to {0}…", instance);
            SetStatus(savingStatus);
            await RunConfigLoadingAsync(async (_, token) =>
            {
                try
                {
                    result = await PublishSavedRemoteDraftAsync(connection, draft.Path, instance.Profile, instance.File, token);
                }
                catch (Exception error) when (IsRemoteOperationError(error))
                {
                    result = (ManagerLocalization.Translate("The remote save could not be verified. Your draft was kept. {0}", error.Message), false);
                }
            }, _updatesLifetime.Token, savingStatus, errorTitle: ManagerLocalization.Translate("Save remote config"));

            if (IsDisposed || Disposing) return;
            if (result is not { } outcome)
            {
                SetStatus(ManagerLocalization.Translate("Remote save was not confirmed. Your local draft was kept."));
                return;
            }

            SetStatus(ManagerLocalization.Translate("{0} · {1}", instance, outcome.Message));
            if (!outcome.Verified)
                MessageBox.Show(this, outcome.Message, ManagerLocalization.Translate("Save remote config"),
                    MessageBoxButtons.OK, MessageBoxIcon.Warning);
        }
        finally { _remoteConfigSaving = false; }
    }

    private static async Task<(string Message, bool Verified)> PublishSavedRemoteDraftAsync(
        RemoteNodeConnection connection, string path, string profile, string file, CancellationToken token,
        bool createBackup = true)
    {
        var draft = RemoteDraft.Load(path, connection, profile, file);
        var outcome = await RemoteWinRm.PublishConfigAsync(connection, path, draft, token, createBackup);
        if (outcome.Status is "saved" or "same" && outcome.Sha256 is { Length: 64 } hash)
        {
            try { draft.UpdateRevision(path, hash); }
            catch (Exception error) when (error is IOException or UnauthorizedAccessException)
            {
                return (ManagerLocalization.Translate("The server verified the config, but the local draft revision could not be saved."), false);
            }
            return (ManagerLocalization.Translate(outcome.Status == "same"
                ? "The server already has this config."
                : outcome.Backup is null ? "Remote config updated." : "Remote config updated. A backup was kept on the server."), true);
        }
        return (ManagerLocalization.Translate(outcome.Status switch
        {
            "conflict" => "The server config changed after this draft was opened. Your draft was kept.",
            "locked" => "The remote config is in use. Your draft was kept.",
            _ => "The remote save could not be verified. Your draft was kept."
        }), false);
    }

    private static bool IsRemoteOperationError(Exception error) =>
        error is IOException or InvalidDataException or TimeoutException or System.ComponentModel.Win32Exception
            or System.Text.Json.JsonException or FormatException or UnauthorizedAccessException;

    private bool ConfirmRemoveSavedRemoteInstance(IWin32Window owner, SavedRemoteInstance instance) =>
        MessageBox.Show(owner, ManagerLocalization.Translate("Remove {0} from the instance list? The config file will not be deleted.", instance),
            ManagerLocalization.Translate("Remove Instance"), MessageBoxButtons.YesNo, MessageBoxIcon.Question,
            MessageBoxDefaultButton.Button2) == DialogResult.Yes;

    private bool TryUpdateSavedRemoteInstance(SavedRemoteInstance instance, SavedRemoteInstance? remove)
    {
        var instances = _settings.RemoteInstances;
        var index = remove is null ? instances.Count : instances.IndexOf(remove);
        if (remove is null) instances.Add(instance);
        else instances.RemoveAt(index);
        try
        {
            _settings.Save();
        }
        catch (Exception error) when (error is IOException or UnauthorizedAccessException)
        {
            if (remove is null) instances.RemoveAt(index);
            else instances.Insert(index, remove);
            return false;
        }

        RefreshInstanceList();
        return true;
    }
}
