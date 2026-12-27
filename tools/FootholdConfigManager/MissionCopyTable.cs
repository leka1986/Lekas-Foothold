using System.Globalization;
using System.Security.Cryptography;
using System.Text;
using System.Text.RegularExpressions;

namespace FootholdConfigManager;

// The web updater accepts a restricted DCS literal format. Retain the original
// text offsets for splicing. Never evaluate a mission or rewrite player tables.
internal sealed class MissionCopyTable : Dictionary<object,object>
{
    internal int Start, End;
    internal Dictionary<string,(int Start,int End,int Left,int Right)>? Fields;
    private static void Require(bool ok, string reason)
    {
        if (!ok) throw new InvalidDataException(reason);
    }
    internal static readonly UTF8Encoding Utf8 = new(false,true);
    internal MissionCopyTable Table(object key) => this.GetValueOrDefault(key) as MissionCopyTable
        ?? throw new InvalidDataException("Expected a mission table at " + key);
    internal string Text(object key) => this.GetValueOrDefault(key) as string
        ?? throw new InvalidDataException("Expected a mission string at " + key);
    internal long Id(string key) => this.GetValueOrDefault(key) is long id ? id :
        throw new InvalidDataException("Invalid mission ID.");
    internal IEnumerable<MissionCopyTable> Tables => Values.Select(v => v as MissionCopyTable
        ?? throw new InvalidDataException("Invalid mission records."));
    internal MissionCopyTable At(IEnumerable<object> path) => path.Aggregate(this,(t,k) => t.Table(k));

    private static readonly Regex Token = new(
        """\G(?:\}|(?:(?:\[(?:"([^"\\\x00-\x1f]*)"|(-?[0-9]{1,15}))\]|(?<bare>[A-Za-z_][A-Za-z_0-9]*))\s*=\s*)?(\{|"(?>(?:[^"\\]+|\\[\s\S])*)"|[+-]?(?:[0-9]+(?:\.[0-9]*)?|\.[0-9]+)(?:[eE][+-]?[0-9]+)?|true|false))""",
        RegexOptions.Compiled | RegexOptions.CultureInvariant, TimeSpan.FromSeconds(2));
    internal static MissionCopyTable Parse(string raw, string name, CancellationToken token, bool captureRootFields = false,
        Dictionary<long,(int Start,int End)>? numericSpans = null)
    {
        Require(raw.Length <= 32*1024*1024, "Mission table too large.");
        var start = Regex.Match(raw, @"\A\uFEFF?\s*" + Regex.Escape(name) + @"\s*=\s*\{");
        Require(start.Success, "Invalid mission assignment.");
        int pos = start.Length, count = 0;
        var root = Read(0);
        Space();
        if (pos < raw.Length && raw[pos] == ';') { pos++; Space(); }
        Require(pos == raw.Length,"Unexpected mission content.");
        return root;

        void Space()
        {
            while (pos < raw.Length)
            {
                if (char.IsWhiteSpace(raw[pos])) { pos++; continue; }
                if (!raw.AsSpan(pos).StartsWith("--")) break;
                pos += 2;
                Require(pos >= raw.Length || raw[pos] != '[', "Unsupported mission comment.");
                while (pos < raw.Length && raw[pos] is not ('\r' or '\n')) pos++;
            }
        }
        MissionCopyTable Read(int depth, bool options = false)
        {
            Require(depth <= 72,"Mission nesting too deep.");
            var t = new MissionCopyTable { Start = pos - 1 };
            long nextIndex = 1; // Lua list fields count independently of explicit keys.
            while (true)
            {
                Space();
                if ((++count & 4095) == 0) token.ThrowIfCancellationRequested();
                Require(count <= 1200000,"Too many mission entries.");
                var match = Token.Match(raw,pos);
                Require(match.Success,"Unsupported mission syntax.");
                pos += match.Length;
                if (!match.Groups[3].Success) { t.End = pos; return t; }
                object key;
                if (match.Groups[1].Success) key = match.Groups[1].Value;
                else if (match.Groups[2].Success) key = long.Parse(match.Groups[2].Value,CultureInfo.InvariantCulture);
                else if (match.Groups["bare"].Success)
                {
                    var identifier = match.Groups["bare"].Value;
                    Require(identifier is not ("and" or "break" or "do" or "else" or "elseif" or "end" or "false" or
                        "for" or "function" or "if" or "in" or "local" or "nil" or "not" or "or" or "repeat" or
                        "return" or "then" or "true" or "until" or "while"), "Invalid mission field name.");
                    key = identifier;
                }
                else key = nextIndex++;
                var value = match.Groups[3].Value;
                object field = value[0] switch {
                    '{' => Read(depth+1,key is "AddPropAircraft"),
                    '"' => value[1..^1],
                    't' => true, 'f' => false,
                    _ when long.TryParse(value, NumberStyles.Integer,CultureInfo.InvariantCulture,out var id) => id,
                    _ when double.TryParse(value, NumberStyles.Float,CultureInfo.InvariantCulture,out var number)
                        && double.IsFinite(number) => number,
                    _ => throw new InvalidDataException("Invalid mission value.")
                };
                Require(t.TryAdd(key,field),"Duplicate mission field.");
                int endValue = pos;
                Space();
                if (pos < raw.Length && raw[pos] is ',' or ';') pos++;
                else Require(pos < raw.Length && raw[pos] == '}', "Missing field separator.");
                if (depth == 0 && key is long numberKey) numericSpans?.Add(numberKey,(match.Index,pos));
                if (key is string name && (options || depth == 0 && captureRootFields || name is "livery_id" or "onboard_num" or "hardpoint_racks" or "AddPropAircraft"))
                {
                    // Capture the complete field for removal, and the literal alone for copying.
                    t.Fields ??= new(StringComparer.Ordinal);
                    t.Fields.Add(name,(match.Index,pos,match.Groups[3].Index,endValue));
                }
            }
        }
    }

    internal Dictionary<(object,object),object[]> StaticKeys()
    {
        var result = new Dictionary<(object,object),object[]>();
        foreach (var side in Table("coalition").Keys)
        {
            var countries = Table("coalition").Table(side).Table("country");
            foreach (var i in countries.Keys)
                if (countries.Table(i).ContainsKey("static"))
                    result.Add((side,i),countries.Table(i).Table("static").Table("group").Keys.ToArray());
        }
        return result;
    }

    // Only the original static groups belong to the author. All IDs, including
    // extra player statics, are checked separately before adding an aircraft.
    internal string Protected(Dictionary<(object,object),object[]> statics)
    {
        var reduced = MissionLayout.ManagedLayout(this);
        var coalitions = new MissionCopyTable();
        reduced["coalition"] = coalitions;
        foreach (var side in Table("coalition").Keys)
        {
            var s = Table("coalition").Table(side);
            var team = Clone(s);
            coalitions.Add(side,team);
            var countries = new MissionCopyTable();
            team["country"] = countries;
            var original = s.Table("country");
            foreach (var i in original.Keys)
            {
                var country = Clone(original.Table(i));
                countries.Add(i,country);
                if (!statics.TryGetValue((side,i),out var keys)) { country.Remove("static"); continue; }
                var existing = Clone(country.Table("static"));
                var keep = new MissionCopyTable();
                foreach (var key in keys) keep.Add(key,existing.Table("group").Table(key));
                existing["group"] = keep;
                country["static"] = existing;
            }
        }
        return reduced.Fingerprint();

        static MissionCopyTable Clone(MissionCopyTable value)
        {
            var result = new MissionCopyTable();
            foreach (var e in value) result.Add(e.Key,e.Value);
            return result;
        }
    }

    internal string Fingerprint()
    {
        using var sha = SHA256.Create();
        using var stream = new CryptoStream(Stream.Null,sha,CryptoStreamMode.Write);
        using var writer = new BinaryWriter(stream,Utf8,true);
        Write(this);
        writer.Flush(); stream.FlushFinalBlock();
        return Convert.ToHexString(sha.Hash!);

        void Write(object value)
        {
            switch (value)
            {
                case MissionCopyTable table:
                    writer.Write((byte)1); writer.Write(table.Count);
                    foreach (var key in table.Keys.OfType<long>().Order()) { Write(key); Write(table[key]); }
                    foreach (var key in table.Keys.OfType<string>().Order(StringComparer.Ordinal)) { Write(key); Write(table[key]); }
                    break;
                case string s: writer.Write((byte)2); writer.Write(s); break;
                case long l: writer.Write((byte)3); writer.Write(l); break;
                case double d: writer.Write((byte)4); writer.Write(d); break;
                case bool b: writer.Write((byte)5); writer.Write(b); break;
                default: throw new InvalidDataException("Unsupported mission value.");
            }
        }
    }
}
