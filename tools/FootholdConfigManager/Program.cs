namespace FootholdConfigManager;

internal static class Program
{
    [STAThread]
    private static int Main(string[] args)
    {
        if (ManagerSelfUpdater.TryRunHelper(args, out var updateExitCode)) return updateExitCode;
        if (ManagerSelfUpdater.TryCompleteLegacyHandoff(args, out var migrationExitCode)) return migrationExitCode;
        try
        {
            ExperimentBootstrap.Initialize(args.Any(arg => arg.Equals("--normal-data", StringComparison.OrdinalIgnoreCase)));
        }
        catch (Exception error) when (error is IOException or UnauthorizedAccessException)
        {
            if (args.Length > 0) Console.Error.WriteLine(error.Message);
            else
            {
                ApplicationConfiguration.Initialize();
                MessageBox.Show(ManagerLocalization.Translate("The experiment data folder could not be prepared.{0}{1}", Environment.NewLine, error.Message),
                    "Foothold Config Manager", MessageBoxButtons.OK, MessageBoxIcon.Error);
            }
            return 3;
        }
#if !FOOTHOLD_USER_BUILD
        if (args.Length > 0 && args[0].Equals("--self-test-stability", StringComparison.OrdinalIgnoreCase))
        {
            return StabilityRegressionSelfTest.Run();
        }

        if (args.Length > 0 && args[0].Equals("--self-test-merge", StringComparison.OrdinalIgnoreCase))
        {
            return MainForm.RunMergeRegressionSelfTest();
        }

        if (args.Length > 0 && args[0].Equals("--performance-probe", StringComparison.OrdinalIgnoreCase))
        {
            ApplicationConfiguration.Initialize();
            return MainForm.RunPerformanceProbe(args.Skip(1).ToList());
        }
#endif

        if (args.Length > 0 && args[0].Equals("--check", StringComparison.OrdinalIgnoreCase))
        {
            var path = args.Length > 1
                ? args[1]
                : FindCommandConfig();
            if (path is null)
            {
                return 2;
            }

            var document = ConfigDocument.Load(path);
            return document.Validate().Count == 0 ? 0 : 1;
        }

        if (args.Length > 0 && args[0].Equals("--audit", StringComparison.OrdinalIgnoreCase))
        {
            var path = args.Length > 1
                ? args[1]
                : FindCommandConfig();
            if (path is null)
            {
                return 2;
            }

            var logPath = args.Length > 2
                ? args[2]
                : System.IO.Path.Combine(AppContext.BaseDirectory, "FootholdConfigManager.audit.log");
            var document = ConfigDocument.Load(path);
            var lines = document.BuildAuditLines(out var ok);
            Directory.CreateDirectory(System.IO.Path.GetDirectoryName(logPath) ?? ".");
            File.WriteAllLines(logPath, lines);
            Console.WriteLine(logPath);
            return ok ? 0 : 1;
        }

        var requestAdminOnLoad = args.Any(arg => arg.Equals("--admin", StringComparison.OrdinalIgnoreCase));
        ApplicationConfiguration.Initialize();
        if (ManagerDataLocation.IsManaged && !PrepareNormalDataLocation()) return 3;
        ManagerLocalization.Activate(ManagerLocalization.Load(
            ManagerDataLocation.ReadLanguageForStartup(RuntimeSettings.SettingsDirectory)));

        SingleInstanceCoordinator instance;
        try
        {
            instance = SingleInstanceCoordinator.Enter(RuntimeSettings.SettingsDirectory, requestAdminOnLoad);
        }
        catch (Exception error) when (error is ArgumentException or IOException or UnauthorizedAccessException or
            System.ComponentModel.Win32Exception or InvalidOperationException or WaitHandleCannotBeOpenedException or System.Security.SecurityException)
        {
            MessageBox.Show(ManagerLocalization.Translate("The manager could not take ownership of this data folder.{0}{1}", Environment.NewLine, error.Message),
                "Foothold Config Manager", MessageBoxButtons.OK, MessageBoxIcon.Error);
            return 3;
        }
        using (instance)
        {
            if (!instance.IsOwner)
            {
                if (instance.SecondaryResult != 0)
                {
                    MessageBox.Show(instance.FailureReason, "Foothold Config Manager", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                }
                return instance.SecondaryResult;
            }
            var restartForRecovery = false;
            RuntimeSettings? settings = null;
            using var lease = ManagerDataLocation.IsManaged ? OpenDataFolderOrRecover(out restartForRecovery, out settings) : null;
            if (restartForRecovery)
            {
                instance.Dispose();
                return RestartManager(args);
            }
            if (ManagerDataLocation.IsManaged && lease is null) return 3;
            InstallCrashLogging();
            using var warehouseProbe = WarehouseLayoutProbe.StartIfEnabled();
            var picture = SplashPictureSequence.SelectAndAdvance(Path.Combine(RuntimeSettings.SettingsDirectory, "splash-next.txt"));
            using var loading = new LoadingScreenController(picture, settings);
            using var startup = new ManagerStartupContext(instance, loading, requestAdminOnLoad);
            Application.Run(startup);
            if (startup.DataFolderChange is not { } change) return 0;
            var source = RuntimeSettings.SettingsDirectory;
            try { ManagerDataLocation.ApplyChange(source, change); }
            catch (Exception error) when (ManagerDataLocation.IsFolderError(error))
            {
                MessageBox.Show(ManagerLocalization.Translate("The folder change could not be completed. The current folder is still selected.{0}{1}", Environment.NewLine, error.Message),
                    ManagerLocalization.Translate("Change Manager Data Folder"),
                    MessageBoxButtons.OK, MessageBoxIcon.Warning);
            }
            if (!change.Restart) return 0;
        }
        return RestartManager(args);
    }

    private static bool PrepareNormalDataLocation()
    {
        try
        {
            ManagerDataLocation.ReadSelection();
            if (ManagerDataLocation.SelectedDirectory is not null) return true;

            var legacy = ManagerDataLocation.LegacyDirectory;
            var destination = ManagerDataLocation.DefaultDirectory;
            if (!legacy.Equals(destination, StringComparison.OrdinalIgnoreCase) &&
                ManagerDataLocation.HasManagerData(legacy) &&
                ManagerDataLocation.Inspect(destination) == ManagerDataLocation.DestinationKind.Empty)
            {
                ManagerLocalization.Activate(ManagerLocalization.Load(ManagerDataLocation.ReadLanguageForStartup(legacy)));
                var choice = MessageBox.Show(
                    ManagerLocalization.Translate("Windows Saved Games is now in a different location. Copy your existing Manager data to:{0}{0}{1}{0}{0}Choose No to keep using the existing Manager data folder.", Environment.NewLine, destination),
                    "Foothold Config Manager", MessageBoxButtons.YesNo, MessageBoxIcon.Question);
                if (choice == DialogResult.Yes)
                {
                    using var lease = ManagerDataLocation.AcquireLease(legacy, create: false);
                    ManagerDataLocation.ApplyChange(legacy, new(destination, true, false, false));
                }
                else
                {
                    ManagerDataLocation.SelectExisting(legacy, useDefault: false);
                }
            }
            return true;
        }
        catch (Exception error) when (ManagerDataLocation.IsFolderError(error))
        {
            MessageBox.Show(error.Message, "Foothold Config Manager", MessageBoxButtons.OK, MessageBoxIcon.Warning);
            return false;
        }
    }

    private static string? FindCommandConfig()
    {
        try
        {
            if (ManagerDataLocation.IsManaged)
            {
                ManagerDataLocation.ReadSelection();
                if (ManagerDataLocation.SelectedDirectory is { } folder)
                    ManagerDataLocation.ValidateExistingData(folder);
            }
            return RuntimeSettings.Load().FindRememberedConfig() ??
                   RuntimeSettings.FindSavedGamesConfigs().FirstOrDefault() ??
                   (ExperimentBootstrap.IsIsolated ? null : ConfigDocument.FindDefaultConfig());
        }
        catch (Exception error) when (ManagerDataLocation.IsFolderError(error))
        {
            Console.Error.WriteLine(error.Message);
            return null;
        }
    }

    private static FileStream? OpenDataFolderOrRecover(out bool restart, out RuntimeSettings? settings)
    {
        restart = false;
        settings = null;
        while (true)
        {
            try { return ManagerDataLocation.AcquireStartupLease(out settings); }
            catch (Exception error) when (ManagerDataLocation.IsFolderError(error))
            {
                var choice = MessageBox.Show(
                    ManagerLocalization.Translate("The Manager data folder could not be opened.{0}{1}{0}{2}{0}{0}Yes: retry. No: choose another data folder. Cancel: exit.", Environment.NewLine, RuntimeSettings.SettingsDirectory, error.Message),
                    "Foothold Config Manager", MessageBoxButtons.YesNoCancel, MessageBoxIcon.Warning,
                    MessageBoxDefaultButton.Button3);
                if (choice == DialogResult.Cancel) return null;
                if (choice == DialogResult.Yes) continue;

                using var dialog = new MainForm.ManagerDataFolderDialog(current: null);
                if (dialog.ShowDialog() != DialogResult.OK || dialog.Selection is not { } selection) continue;
                try { ManagerDataLocation.SelectExisting(selection.Destination, selection.UseWindowsDefault); }
                catch (Exception selectionError) when (ManagerDataLocation.IsFolderError(selectionError))
                {
                    MessageBox.Show(selectionError.Message, dialog.Text, MessageBoxButtons.OK, MessageBoxIcon.Warning);
                    continue;
                }
                // A new root needs a new single-instance identity.
                restart = true;
                return null;
            }
        }
    }

    private static int RestartManager(IEnumerable<string> args)
    {
        try
        {
            var start = new System.Diagnostics.ProcessStartInfo(Application.ExecutablePath);
            foreach (var arg in args) start.ArgumentList.Add(arg);
            using var process = System.Diagnostics.Process.Start(start);
            return 0;
        }
        catch (System.ComponentModel.Win32Exception error)
        {
            MessageBox.Show(error.Message, ManagerLocalization.Translate("Restart Manager"), MessageBoxButtons.OK, MessageBoxIcon.Warning);
            return 3;
        }
    }

    private static void InstallCrashLogging()
    {
        Application.SetUnhandledExceptionMode(UnhandledExceptionMode.CatchException);
        Application.ThreadException += (_, args) =>
        {
            var logPath = WriteCrashLog("ui-thread", args.Exception);
            MessageBox.Show(
                ManagerLocalization.Translate("Foothold Config Manager crashed. A crash log was written to:{0}{1}", Environment.NewLine, logPath),
                "Foothold Config Manager",
                MessageBoxButtons.OK,
                MessageBoxIcon.Error);
        };
        AppDomain.CurrentDomain.UnhandledException += (_, args) =>
        {
            if (args.ExceptionObject is Exception ex)
            {
                WriteCrashLog("unhandled", ex);
            }
        };
        TaskScheduler.UnobservedTaskException += (_, args) =>
        {
            WriteCrashLog("task", args.Exception);
            args.SetObserved();
        };
    }

    private static string WriteCrashLog(string source, Exception exception)
    {
        try
        {
            var directory = Path.Combine(RuntimeSettings.SettingsDirectory, "logs");
            Directory.CreateDirectory(directory);
            PruneCrashLogs(directory);
            var path = Path.Combine(directory, "crash-" + DateTime.Now.ToString("yyyyMMdd-HHmmss-fff") + ".log");
            File.WriteAllText(path,
                "Foothold Config Manager crash" + Environment.NewLine +
                "Time: " + DateTime.Now.ToString("O") + Environment.NewLine +
                "Source: " + source + Environment.NewLine +
                "Executable: " + (Environment.ProcessPath ?? AppContext.BaseDirectory) + Environment.NewLine +
                "Version: " + ManagerBuildInfo.VersionText + Environment.NewLine +
                Environment.NewLine +
                exception);
            return path;
        }
        catch
        {
            return Path.Combine(RuntimeSettings.SettingsDirectory, "logs");
        }
    }

    private static void PruneCrashLogs(string directory)
    {
        foreach (var file in Directory.GetFiles(directory, "crash-*.log")
                     .OrderByDescending(File.GetLastWriteTimeUtc)
                     .Skip(20))
        {
            File.Delete(file);
        }
    }
}
