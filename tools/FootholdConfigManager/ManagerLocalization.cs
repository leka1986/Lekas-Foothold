using System.Globalization;
using System.Text;
using System.Text.Encodings.Web;
using System.Text.Json;

namespace FootholdConfigManager;

internal sealed class ManagerLocalization
{
    internal static readonly (string Code, string Name)[] Languages =
    [
        ("EN", "English"), ("DE", "Deutsch"), ("FR", "Français"), ("ES", "Español"),
        ("RU", "Русский"), ("PT-BR", "Português (Brasil)"), ("TR", "Türkçe"), ("IT", "Italiano"),
        ("zh-TW", "繁體中文"), ("zh-CN", "简体中文")
    ];

    internal const string DefaultLocale = "EN";
    private const string SourcePrefix = "Source:";
    internal const string TextAliasesFileName = "ManagerTextAliases.json";
    private const string ResourcePrefix = "FootholdConfigManager.Localization.";
    private static readonly Dictionary<string, string> SourceKeys = ReadSourceKeys();
    private static readonly Dictionary<string, string> English = ReadCatalog(DefaultLocale)
        ?? throw new InvalidDataException("The Manager English language catalog is missing.");
    private static readonly ILookup<string, KeyValuePair<string, string>> ConfigVariants = English
        .Where(pair => pair.Key.StartsWith("Config.", StringComparison.Ordinal) &&
            (pair.Key.Contains(".Help.", StringComparison.Ordinal) || pair.Key.Contains(".Label.", StringComparison.Ordinal)))
        .ToLookup(pair => pair.Key[..pair.Key.LastIndexOf('.')], StringComparer.Ordinal);
    private static ManagerLocalization _active = new(DefaultLocale, English);

    private static readonly JsonSerializerOptions EditableCatalogOptions = new()
    {
        WriteIndented = true,
        Encoder = JavaScriptEncoder.UnsafeRelaxedJsonEscaping
    };
    private sealed record EditableTranslation(string English, string Bundled, string Text);

    private readonly Dictionary<string, string> _strings;
    private readonly string? _editableDirectory;

    internal string Locale { get; }
    internal static string ActiveLocale => Volatile.Read(ref _active).Locale;
    internal static bool IsEnglish => ActiveLocale == DefaultLocale;

    private ManagerLocalization(string locale, Dictionary<string, string> strings, string? editableDirectory = null)
    {
        Locale = locale;
        _strings = strings;
        _editableDirectory = editableDirectory;
    }

    internal static string CatalogFileName(string locale) => $"ManagerStrings.{locale}.json";

    internal static ManagerLocalization Load(string? requestedLocale)
    {
        var candidate = requestedLocale?.Trim();
        var locale = Array.Find(Languages, language => string.Equals(language.Code, candidate, StringComparison.OrdinalIgnoreCase)).Code
            ?? DefaultLocale;
        var directory = Path.Combine(RuntimeSettings.SettingsDirectory, "Localization");
        var active = Volatile.Read(ref _active);
        if (locale == active.Locale && StringComparer.OrdinalIgnoreCase.Equals(active._editableDirectory, directory))
            return active;

        var strings = locale == DefaultLocale ? English : ReadCatalog(locale);
        return strings is null
            ? new(DefaultLocale, ApplyEditableCatalog(directory, DefaultLocale, English), directory)
            : new(locale, ApplyEditableCatalog(directory, locale, strings), directory);
    }

    internal string Text(string key)
    {
        if (key.StartsWith(SourcePrefix, StringComparison.Ordinal) &&
            SourceKeys.TryGetValue(key[SourcePrefix.Length..], out var stableKey))
            key = stableKey;
        return _strings.TryGetValue(key, out var translated) && !string.IsNullOrWhiteSpace(translated)
            ? translated : English[key];
    }

    internal static void Activate(ManagerLocalization localization) => Volatile.Write(ref _active, localization);

    internal static string Translate(string english, params object?[] arguments)
    {
        var format = Volatile.Read(ref _active).TranslateSource(english);
        return arguments.Length == 0 ? format : string.Format(CultureInfo.CurrentCulture, format, arguments);
    }

    internal static string Lookup(string key, params object?[] arguments)
    {
        var format = Volatile.Read(ref _active).Text(key);
        return arguments.Length == 0 ? format : string.Format(CultureInfo.CurrentCulture, format, arguments);
    }

    private string TranslateSource(string english)
    {
        var normalized = NormalizeLines(english);
        if (!SourceKeys.TryGetValue(normalized, out var key)) return english;
        var translated = Text(key);
        return Locale == DefaultLocale && translated == normalized ? english : translated;
    }

    internal string ConfigText(string settingKey, string part, string sourceText)
    {
        var key = $"Config.{settingKey}.{part}";
        var original = NormalizeLines(sourceText);
        if (English.TryGetValue(key, out var english) && original == NormalizeLines(english))
            return ConfigCaption(key, sourceText, english);

        foreach (var variant in ConfigVariants[key])
            if (original == NormalizeLines(variant.Value))
                return ConfigCaption(variant.Key, sourceText, variant.Value);

        // Independently authored config wording keeps its own meaning.
        return TranslateSource(sourceText);
    }

    private string ConfigCaption(string key, string sourceText, string english)
    {
        var translated = Text(key);
        return Locale == DefaultLocale && translated == english ? sourceText : translated;
    }

    private static string NormalizeLines(string text) =>
        text.Replace("\r\n", "\n", StringComparison.Ordinal).Replace('\r', '\n').Trim();

    private static Dictionary<string, string> ApplyEditableCatalog(
        string directory, string locale, Dictionary<string, string> bundled)
    {
        var path = Path.Combine(directory, CatalogFileName(locale));
        try
        {
            if (!File.Exists(path))
            {
                var editable = bundled.Where(pair => !pair.Key.StartsWith(SourcePrefix, StringComparison.Ordinal))
                    .ToDictionary(pair => pair.Key, pair => new EditableTranslation(English[pair.Key], pair.Value, pair.Value), StringComparer.Ordinal);
                var bytes = JsonSerializer.SerializeToUtf8Bytes(editable, EditableCatalogOptions);
                Directory.CreateDirectory(directory);
                using var newFile = File.Open(path, FileMode.CreateNew, FileAccess.Write, FileShare.Read);
                newFile.Write(bytes);
                return bundled;
            }

            using var file = File.OpenRead(path);
            var edits = JsonSerializer.Deserialize<Dictionary<string, EditableTranslation>>(file);
            if (edits is null) return bundled;
            Dictionary<string, string>? applied = null;
            foreach (var (key, edit) in edits)
            {
                if (edit is null || key.StartsWith(SourcePrefix, StringComparison.Ordinal) ||
                    !English.TryGetValue(key, out var english) || edit.English != english ||
                    edit.Text == edit.Bundled || string.IsNullOrWhiteSpace(edit.Text) ||
                    !bundled.ContainsKey(key) || !IsUsableFormat(english, edit.Text))
                    continue;
                applied ??= new Dictionary<string, string>(bundled, StringComparer.Ordinal);
                applied[key] = edit.Text;
            }
            return applied ?? bundled;
        }
        catch (Exception error) when (ManagerDataLocation.IsFolderError(error))
        {
            return bundled;
        }
    }

    private static bool IsUsableFormat(string english, string translated)
    {
        // Config help and Lua examples are displayed verbatim.
        if (!english.Contains("{0", StringComparison.Ordinal)) return true;
        try
        {
            return CompositeFormat.Parse(translated).MinimumArgumentCount ==
                CompositeFormat.Parse(english).MinimumArgumentCount;
        }
        catch (FormatException)
        {
            return false;
        }
    }

    private static Dictionary<string, string> ReadSourceKeys()
    {
        using var stream = typeof(ManagerLocalization).Assembly.GetManifestResourceStream(ResourcePrefix + TextAliasesFileName)
            ?? throw new InvalidDataException("Manager localization keys are missing.");
        var aliases = JsonSerializer.Deserialize<Dictionary<string, string>>(stream)
            ?? throw new InvalidDataException("Manager localization keys are empty.");
        return aliases.ToDictionary(pair => pair.Value, pair => pair.Key, StringComparer.Ordinal);
    }

    private static Dictionary<string, string>? ReadCatalog(string locale)
    {
        using var stream = typeof(ManagerLocalization).Assembly.GetManifestResourceStream(ResourcePrefix + CatalogFileName(locale));
        if (stream is null) return null;
        var catalog = JsonSerializer.Deserialize<Dictionary<string, string>>(stream);
        if (catalog is null) return null;
        foreach (var (source, key) in SourceKeys)
            if (!catalog.ContainsKey(key) && catalog.TryGetValue(SourcePrefix + source, out var text))
                catalog.Add(key, text);
        return catalog;
    }
}

internal sealed class ManagerLanguageBindings
{
    private readonly List<Action> _refresh = [];

    internal void Bind(Action<string> setText, string english)
    {
        void Apply() => setText(ManagerLocalization.Translate(english));
        Apply();
        _refresh.Add(Apply);
    }

    internal void Refresh()
    {
        foreach (var apply in _refresh) apply();
    }

    internal void Clear() => _refresh.Clear();
}
