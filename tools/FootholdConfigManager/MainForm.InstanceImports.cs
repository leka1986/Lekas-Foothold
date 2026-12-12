namespace FootholdConfigManager;

internal sealed partial class MainForm
{
    private sealed class InstanceImportPlan
    {
        public bool CreateMissing { get; set; }
        public MissionPathIdentity? ReviewedIdentity { get; set; }
        public string Name { get; }
        public ConfigDocument Current { get; }
        public ConfigDocument Output { get; }
        public ConfigDocument? PreviousDefaults { get; }
        public MizMergePreview Preview { get; }
        public List<SelectableValueChoice> ValueChoices { get; }
        public List<SelectableValueChoice> TableChoices { get; }
        public List<SelectableValueChoice> Choices { get; }
        public InstanceImportPlan(string name, ConfigDocument current, ConfigDocument output,
            ConfigDocument? previousDefaults, MizMergePreview preview,
            List<SelectableValueChoice> valueChoices, List<SelectableValueChoice> tableChoices)
        {
            Name = name; Current = current; Output = output; PreviousDefaults = previousDefaults;
            Preview = preview; ValueChoices = valueChoices; TableChoices = tableChoices;
            Choices = valueChoices.Concat(tableChoices).ToList();
            foreach (var choice in Choices) choice.ImportPlan = this;
        }
    }

    private static InstanceImportPlan PrepareInstanceImport(ConfigDocument current, ConfigDocument incoming,
        ConfigDocument? previousDefaults, string name)
    {
        var preview = MergeCurrentConfigIntoNewConfig(current, incoming, previousDefaults);
        var values = preview.KeptValues.Select(item => new SelectableValueChoice(
            item.Key, item.CurrentValue, item.NewDefault, item.Entry.EffectiveDescription)).ToList();
        var tables = BuildKeptTableChoices(preview, ManagerLocalization.Translate("current table text"), ManagerLocalization.Translate("new source table text"));
        return new InstanceImportPlan(name, current, incoming, previousDefaults, preview, values, tables);
    }

    private static void ApplyInstanceImportChoices(InstanceImportPlan plan)
    {
        ApplyKeptTableChoices(plan.Output, plan.Preview, plan.TableChoices);
        ApplyKeptValueChoices(plan.Output, plan.Preview, plan.ValueChoices);
    }
    private sealed class InstanceImportScope
    {
        public InstanceImportPlan Current { get; }
        public bool AllInstances { get; set; }
        public int TargetCount { get; }
        public List<string> Skipped { get; } = new();
        private readonly ConfigDocument _cleanSource;
        public ConfigDocument CleanSource => _cleanSource;
        private readonly List<(string Name, string Path)> _targets;
        private List<InstanceImportPlan>? _allPlans;
        private CancellationTokenSource? _preparationCts;
        private Task<List<InstanceImportPlan>>? _preparationTask;
        public InstanceImportScope(MainForm owner, InstanceImportPlan current, ConfigDocument cleanSource)
        {
            Current = current; _cleanSource = cleanSource;
            var fileName = System.IO.Path.GetFileName(current.Current.Path);
            _targets = owner._settings.ServerProfiles.Select(profile =>
                (Name: profile.Name, Path: ResolveMatchingCopyTargetPath(profile.ConfigPath, fileName)))
                .Where(target => !PathsEqual(target.Path, current.Current.Path))
                .DistinctBy(target => target.Path, StringComparer.OrdinalIgnoreCase).ToList();
            TargetCount = 1 + _targets.Count(target => File.Exists(target.Path));
        }
        public List<InstanceImportPlan> Plans
        {
            get
            {
                if (!AllInstances) return new List<InstanceImportPlan> { Current };
                if (_allPlans is not null) return _allPlans;
                if (_preparationTask is not null) return _preparationTask.GetAwaiter().GetResult();
                return BuildAllPlans(CancellationToken.None);
            }
        }
        public Task<List<InstanceImportPlan>> PrepareAllAsync()
        {
            if (!AllInstances) return Task.FromResult(new List<InstanceImportPlan> { Current });
            if (_allPlans is not null) return Task.FromResult(_allPlans);
            if (_preparationTask is not null) return _preparationTask;
            _preparationCts = new CancellationTokenSource();
            var token = _preparationCts.Token;
            _preparationTask = Task.Run(() => BuildAllPlans(token), token);
            return _preparationTask;
        }
        public void CancelPreparation() => _preparationCts?.Cancel();
        public async Task CancelAndWaitForPreparationAsync()
        {
            var task = _preparationTask;
            var cancellation = _preparationCts;
            if (task is null || cancellation is null) return;
            var token = cancellation.Token;
            cancellation.Cancel();
            try { await task; }
            catch (OperationCanceledException ex) when (token.IsCancellationRequested && ex.CancellationToken == token) { }
            finally
            {
                if (ReferenceEquals(_preparationTask, task))
                {
                    _preparationTask = null;
                    _preparationCts = null;
                    cancellation.Dispose();
                }
            }
        }
        private List<InstanceImportPlan> BuildAllPlans(CancellationToken token)
        {
            token.ThrowIfCancellationRequested();
            if (_allPlans is not null) return _allPlans;
            var plans = new List<InstanceImportPlan> { Current };
            var skipped = new List<string>();
            List<StoredMizDefaultsInfo>? defaultSources = null;
            Dictionary<string, ConfigDocument>? successfulDefaults = null;
            ConfigDocument? LoadPreviousDefaults(string configPath)
            {
                defaultSources ??= LoadStoredRestoreDefaultsSources();
                var source = SelectStoredMizDefaultsForConfig(defaultSources, configPath);
                if (source is null) return null;
                string key;
                try { key = Path.GetFullPath(source.ConfigPath); }
                catch { return null; }
                if (successfulDefaults is not null && successfulDefaults.TryGetValue(key, out var cached))
                    return File.Exists(source.ConfigPath) ? cached : null;
                var document = TryLoadStoredMizDefaults(source);
                if (document is not null)
                    (successfulDefaults ??= new(StringComparer.OrdinalIgnoreCase)).Add(key, document);
                return document;
            }
            foreach (var target in _targets)
            {
                token.ThrowIfCancellationRequested();
                try
                {
                    if (!File.Exists(target.Path))
                    {
                        skipped.Add(ManagerLocalization.Translate("{0}: matching config is missing.", target.Name));
                        continue;
                    }
                    var current = ConfigDocument.Load(target.Path);
                    var currentErrors = current.ValidateForImport(new List<string>());
                    if (currentErrors.Count > 0) throw new InvalidOperationException(string.Join(Environment.NewLine, currentErrors.Take(8)));
                    token.ThrowIfCancellationRequested();
                    var plan = PrepareInstanceImport(current, _cleanSource.CreateWorkingCopy(),
                        LoadPreviousDefaults(target.Path), target.Name);
                    var errors = plan.Output.ValidateForImport(plan.Preview.ImportWarnings);
                    if (errors.Count > 0) throw new InvalidOperationException(string.Join(Environment.NewLine, errors.Take(8)));
                    token.ThrowIfCancellationRequested();
                    plans.Add(plan);
                }
                catch (OperationCanceledException ex) when (token.IsCancellationRequested && ex.CancellationToken == token) { throw; }
                catch (Exception ex) { skipped.Add(target.Name + ": " + ex.Message); }
            }
            token.ThrowIfCancellationRequested();
            Skipped.AddRange(skipped);
            _allPlans = plans;
            return plans;
        }
    }

    private sealed class InstanceImportResult
    {
        public bool Cancelled { get; set; }
        public List<InstanceImportPlan> Updated { get; } = new();
        public List<string> Warnings { get; } = new();
        public List<string> Failed { get; } = new();
    }

    private async Task<InstanceImportResult> CommitInstanceImports(InstanceImportScope scope, string sourcePath,
        ExtractedMizConfig? extracted, IProgress<LoadingProgress>? progress = null)
    {
        return await CommitInstanceImportPlans(scope.Plans, scope.CleanSource, sourcePath, extracted, progress);
    }

    private async Task<InstanceImportResult> CommitInstanceImportPlans(IReadOnlyList<InstanceImportPlan> plans,
        ConfigDocument cleanSource, string sourcePath, ExtractedMizConfig? extracted,
        IProgress<LoadingProgress>? progress = null, CancellationToken token = default, bool recordRelease = true)
    {
        var result = new InstanceImportResult();
        var instanceNumber = 0;
        foreach (var plan in plans)
        {
            token.ThrowIfCancellationRequested();
            instanceNumber++;
            if (progress is not null)
            {
                progress.Report(new LoadingProgress(ManagerLocalization.Translate("Validating instance {0} of {1}…", instanceNumber, plans.Count), instanceNumber - 1, plans.Count));
                await Task.Delay(1);
            }
            ApplyInstanceImportChoices(plan);
            var errors = plan.Output.ValidateForImport(plan.Preview.ImportWarnings);
            if (errors.Count > 0)
                throw new InvalidOperationException(plan.Name + ": " + string.Join(Environment.NewLine, errors.Take(8)));
        }

        instanceNumber = 0;
        foreach (var plan in plans)
        {
            instanceNumber++;
            if (progress is not null)
            {
                progress.Report(new LoadingProgress(ManagerLocalization.Translate("Updating instance {0} of {1}: {2}…", instanceNumber, plans.Count, plan.Name), instanceNumber - 1, plans.Count));
                await Task.Delay(1);
            }
            if (token.IsCancellationRequested)
            {
                if (result.Updated.Count == 0) token.ThrowIfCancellationRequested();
                result.Cancelled = true;
                break;
            }
            FileStream? newConfigReservation = null;
            try
            {
                plan.ReviewedIdentity?.RequireUnchanged();
                if (plan.CreateMissing)
                {
                    if (!Directory.Exists(Path.GetDirectoryName(plan.Current.Path)))
                        throw new DirectoryNotFoundException(ManagerLocalization.Translate("The reviewed Config folder is unavailable."));
                    newConfigReservation = new FileStream(plan.Current.Path, FileMode.CreateNew,
                        FileAccess.ReadWrite, FileShare.Read | FileShare.Delete);
                }
                else
                    StoreConfigBackup(plan.Current.Path, sourcePath, _settings.ServerProfiles,
                        ConfigBackupsDirectory, ConfigBackupsIndexPath, extracted is null ? "config" : "miz");
                plan.Output.SaveImportedTo(plan.Current.Path, plan.Preview.ImportWarnings);
            }
            catch (Exception ex)
            {
                try
                {
                    if (newConfigReservation is not null && File.Exists(plan.Current.Path) && new FileInfo(plan.Current.Path).Length == 0)
                        File.Delete(plan.Current.Path);
                }
                catch (Exception cleanupError) when (cleanupError is IOException or UnauthorizedAccessException)
                {
                    result.Warnings.Add(ManagerLocalization.Translate("{0}: could not remove the empty Config reservation at {1}: {2}", plan.Name, plan.Current.Path, cleanupError.Message));
                }
                result.Failed.Add(plan.Name + ": " + ex.Message);
                continue;
            }
            finally { newConfigReservation?.Dispose(); }
            result.Updated.Add(plan);
            InvalidateMissionConfigHeaders(new[] { plan.Current.Path });
            result.Warnings.AddRange(plan.Preview.ImportWarnings.Select(warning => plan.Name + ": " + warning));
            try
            {
                var markerWarning = PersistImportedBucketNewItems(plan.Current.Path, plan.Preview);
                if (markerWarning is not null) result.Warnings.Add(plan.Name + ": " + markerWarning);
                if (!TrySyncActivePresetFromLive(plan.Current.Path, out var presetName, out var presetError))
                    result.Warnings.Add(ManagerLocalization.Translate("{0}: active preset {1} could not be updated: {2}", plan.Name, presetName, presetError));
            }
            catch (Exception ex)
            {
                result.Warnings.Add(ManagerLocalization.Translate("{0}: config updated, but its review markers or preset could not be synchronized: {1}", plan.Name, ex.Message));
            }
            if (plan.Preview.DefaultedPlayerValues.Count > 0)
                result.Warnings.Add(ManagerLocalization.Translate("{0}: unsupported current values use source defaults: {1}",
                    plan.Name, string.Join(", ", plan.Preview.DefaultedPlayerValues.Select(item => item.Key))));
        }

        if (progress is not null)
        {
            progress.Report(new LoadingProgress(ManagerLocalization.Translate("Finishing instance updates…"), plans.Count, plans.Count));
            await Task.Delay(1);
        }
        if (result.Updated.Count > 0)
        {
            if (recordRelease) RecordImportedMissionRelease(cleanSource);
            try
            {
                var targets = result.Updated.Select(plan => plan.Current.Path).ToList();
                if (extracted is not null)
                    StoreMizDefaults(sourcePath, extracted, targetConfigPaths: targets);
                else
                    StoreConfigDefaults(sourcePath, targets, cleanSource);
            }
            catch (Exception ex)
            {
                result.Warnings.Add(ManagerLocalization.Translate("Configs were updated, but clean source defaults could not be stored: {0}", ex.Message));
            }
        }
        return result;
    }

    private async Task CompleteInstanceImports(InstanceImportScope scope, string sourcePath, ExtractedMizConfig? extracted,
        IProgress<LoadingProgress>? progress = null)
    {
        var result = await CommitInstanceImports(scope, sourcePath, extracted, progress);
        if (result.Updated.Contains(scope.Current))
        {
            UpdateSelectedInstanceConfigPath(scope.Current.Current.Path);
            LoadConfig(scope.Current.Current.Path);
            ApplyImportedNewMarkers(CaptureImportedNewMarkers(scope.Current.Preview));
        }
        var lines = new List<string>
        {
            ManagerLocalization.Translate("Updated {0} instance(s): {1}", result.Updated.Count, string.Join(", ", result.Updated.Select(plan => plan.Name))),
            ManagerLocalization.Translate("Each updated instance kept its own selected settings and has its own pre-update backup.")
        };
        if (scope.Skipped.Count > 0) lines.Add(ManagerLocalization.Translate("Skipped:") + Environment.NewLine + string.Join(Environment.NewLine, scope.Skipped));
        if (result.Failed.Count > 0) lines.Add(ManagerLocalization.Translate("Not updated:") + Environment.NewLine + string.Join(Environment.NewLine, result.Failed));
        if (result.Warnings.Count > 0) lines.Add(ManagerLocalization.Translate("Warnings:") + Environment.NewLine + string.Join(Environment.NewLine, result.Warnings));
        SetStatus(ManagerLocalization.Translate("Updated {0} instances from {1}.", result.Updated.Count, Path.GetFileName(sourcePath)));
        using var modal = _loadingScreen?.SuspendForModal();
        MessageBox.Show(this, string.Join(Environment.NewLine + Environment.NewLine, lines),
            ManagerLocalization.Translate("Instance update results"), MessageBoxButtons.OK,
            result.Failed.Count + result.Warnings.Count > 0 ? MessageBoxIcon.Warning : MessageBoxIcon.Information);
    }
}
