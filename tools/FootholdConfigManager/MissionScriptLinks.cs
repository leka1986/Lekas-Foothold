using System.Text.RegularExpressions;
using Table = FootholdConfigManager.MissionCopyTable;

namespace FootholdConfigManager;

// Only the two pinned author archives determine script changes. Never infer a
// rename from a missing player file. The Publisher and desktop use the same checks.
internal sealed class MissionScriptLinks
{
    internal sealed record Rule(long Index,string[] Keys,string? Appended);
    internal readonly Dictionary<string,string> Renames = new(StringComparer.Ordinal);
    internal readonly Dictionary<string,string> Added = new(StringComparer.Ordinal);
    internal readonly List<Rule> Rules = [];
    internal bool Changed => Renames.Count!=0 || Added.Count!=0;
    internal static string Call(string key) => $"a_do_script_file(getValueResourceByKey(\\\"{key}\\\"));";
    private static void Check(bool ok)
    {
        if (!ok) throw new InvalidDataException("Unverified mission script change.");
    }

    internal static MissionScriptLinks Inspect(Table source,Table target,Table before,Table after,
        IDictionary<string,string> scripts,Dictionary<string,string> keys,string moose,string text)
    {
        var changes=new MissionScriptLinks();
        var names=new HashSet<string>(StringComparer.OrdinalIgnoreCase);
        var used=new HashSet<string>(StringComparer.Ordinal);
        Check(keys.Keys.All(scripts.ContainsKey));
        foreach (string k in before.Keys)
        {
            var name=before.Text(k);
            var dest=keys.GetValueOrDefault(k,k);
            Check(used.Add(dest));
            var value=after.Text(dest);
            if (!scripts.TryGetValue(k,out var script))
            {
                Check(name==value && !name.EndsWith(".lua",StringComparison.OrdinalIgnoreCase));
                continue;
            }
            Check(name==script && Regex.IsMatch(dest,@"\AResKey_Action_[0-9]+\z") && names.Add(value));
            if (k==moose) Check(value=="Moose_Foothold.lua");
            if (name==value) continue;
            Check(NewName(value) && name is not ("Foothold Config.lua" or "Foothold Config WW2.lua")
                && !before.Values.OfType<string>().Contains(value,StringComparer.OrdinalIgnoreCase));
            changes.Renames.Add(k,value);
        }
        foreach (string key in after.Keys)
        {
            if (used.Contains(key)) continue;
            var name=after.Text(key);
            Check(Regex.IsMatch(key,@"\AResKey_Action_[0-9]+\z") && NewName(name) && names.Add(name)
                && !before.Values.OfType<string>().Contains(name,StringComparer.OrdinalIgnoreCase));
            changes.Added.Add(key,name);
        }
        Check(names.Count<=256 && scripts.All(p=>before.Text(p.Key)==p.Value));
        if (changes.Changed || keys.Count!=0)
            changes.CheckActions(source,target,keys,text);
        return changes;
    }

    private static bool NewName(string name) =>
        Regex.IsMatch(name,@"\A[A-Za-z0-9_][A-Za-z0-9_. ()-]{0,245}\.lua\z")
        && !name.Equals("Foothold Config.lua",StringComparison.OrdinalIgnoreCase)
        && !name.Equals("Foothold Config WW2.lua",StringComparison.OrdinalIgnoreCase);

    // Remove only verified insertions from the comparison view. All original
    // actions, timing, conditions and non-script fields still go through Compare.
    private void CheckActions(Table source,Table target,Dictionary<string,string> keys,string text)
    {
        var old=source.Table("trigrules");
        var rules=target.Table("trigrules");
        var trig=target.Table("trig");
        var pending=Added.Keys.ToHashSet();
        var required=Renames.Keys.Concat(keys.Keys).Select(k=>keys.GetValueOrDefault(k,k)).ToHashSet();
        long last=old.Keys.OfType<long>().DefaultIfEmpty().Max();
        foreach (long index in rules.Keys.Cast<long>().Order().ToArray())
        {
            var row=rules.Table(index);
            var actions=row.Table("actions");
            var list=actions.Keys.Cast<long>().Order().Select(i=>actions.Table(i)).ToArray();
            var loads=list.Where(a=>a.Text("predicate")=="a_do_script_file").Select(a=>a.Text("file")).ToArray();
            if (!loads.Any(k=>Added.ContainsKey(k) || required.Contains(k))) continue;
            var compiled=trig.Table("actions").Text(index);
            foreach (var k in loads)
            {
                Check(compiled.Contains(Call(k),StringComparison.Ordinal));
                required.Remove(k);
            }
            if (!loads.Any(Added.ContainsKey)) continue;
            Check(list.Length==loads.Length && list.All(a=>a.Count==2)
                && actions.Keys.Cast<long>().Order().SequenceEqual(Enumerable.Range(1,list.Length).Select(i=>(long)i)));
            var prefix=string.Concat(loads.Select(Call));
            Check(compiled.StartsWith(prefix,StringComparison.Ordinal));
            foreach (var key in loads.Where(Added.ContainsKey)) Check(pending.Remove(key));
            if (old.ContainsKey(index))
            {
                var kept=new Table();
                foreach (var a in list.Where(a=>!Added.ContainsKey(a.Text("file")))) kept.Add(kept.Count+1L,a);
                row["actions"]=kept;
                trig.Table("actions")[index]=string.Concat(kept.Tables.Select(a=>Call(a.Text("file"))))+compiled[prefix.Length..];
                Rules.Add(new(index,loads,null));
                continue;
            }
            Check(index==++last && loads.All(Added.ContainsKey) && row.Text("eventlist")==""
                && row.Keys.All(k=>k is "predicate" or "comment" or "rules" or "eventlist" or "actions" or "colorItem"));
            var once=row.Text("predicate")=="triggerOnce";
            var schedule=row.Table("rules");
            long seconds=0;
            if (once)
            {
                var timer=schedule.Table(1L);
                seconds=timer.Id("seconds");
                Check(schedule.Count==1 && timer.Count==2 && timer.Text("predicate")=="c_time_after" && seconds>0);
            }
            else Check(row.Text("predicate")=="triggerStart" && schedule.Count==0);
            var field=once ? "func" : "funcStartup";
            Check(compiled==prefix+(once ? $" mission.trig.func[{index}]=nil;" : "")
                && trig.Table("flag")[index] is true
                && trig.Table("conditions").Text(index)==(once ? $"return(c_time_after({seconds}) )" : "return(true)")
                && trig.Table(field).Text(index)==$"if mission.trig.conditions[{index}]() then mission.trig.actions[{index}]() end");
            foreach (var f in new[]{"actions","flag","conditions",field}) trig.Table(f).Remove(index);
            rules.Remove(index);
            Rules.Add(new(index,loads,text[row.Start..row.End]));
        }
        Check(pending.Count==0 && required.Count==0);
    }
}
