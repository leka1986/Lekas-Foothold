using Table = FootholdConfigManager.MissionCopyTable;

namespace FootholdConfigManager;

internal sealed partial class MissionLayout
{
    internal readonly record struct AircraftRoster(int Added,int Removed,bool Routes)
    {
        internal bool HasChanges => Added!=0 || Removed!=0;
    }

    // Apply the reviewed exceptions to the release layout after the loadout edits.
    // Keep the release's group order and the player's exact new and edited templates.
    internal sealed class RosterPatch
    {
        internal readonly HashSet<long> Removed=[];
        internal readonly Dictionary<long,Table> Templates=[];
        internal readonly List<(long Country,string Kind,Table Group)> Added=[];

        internal string Apply(string block,string raw,CancellationToken token)
        {
            const string prefix="coalition=";
            var text=prefix+block;
            var target=Table.Parse(text,"coalition",token);
            List<MissionCopyPlan.Edit> edits=[];
            foreach (var side in target.Tables)
            foreach (var country in side.Table("country").Tables)
            foreach (var kind in new[]{"plane","helicopter","static"})
            {
                var groups=Groups(country,kind);
                var extra=Added.Where(row=>row.Country==country.Id("id") && row.Kind==kind).ToArray();
                if (extra.Length==0 && !groups.Tables.Any(g=>Removed.Contains(g.Id("groupId")) ||
                    Templates.ContainsKey(g.Id("groupId")))) continue;
                var kept=groups.OrderBy(p=>(long)p.Key).Select(p=>(Table)p.Value)
                    .Where(g=>!Removed.Contains(g.Id("groupId")))
                    .Select(g=>Templates.TryGetValue(g.Id("groupId"),out var local)
                        ? raw[local.Start..local.End] : text[g.Start..g.End]);
                var body=ArrayLiteral(kept.Concat(extra.Select(row=>raw[row.Group.Start..row.Group.End])));
                if (country.ContainsKey(kind)) edits.Add(new(groups.Start,groups.End,body));
                else edits.Add(new(country.Start+1,country.Start+1,"[\""+kind+"\"]={[\"group\"]="+body+"},"));
            }
            return MissionCopyEdits.Splice(text,edits.OrderBy(e=>e.Start))[prefix.Length..];
        }
    }

    private static Table Groups(Table country,string kind) =>
        country.ContainsKey(kind) ? country.At([kind,"group"]) : new Table();

    // Work on the disposable comparison tree only. A difference outside this list
    // still needs custom review, even when it also contains ordinary client edits.
    internal static AircraftRoster ReviewAircraftRoster(Table original,Table reviewed,string? target,
        string expected,CancellationToken token,RosterPatch? patch=null,bool ignoreFormations=true)
    {
        static Dictionary<(string Side,long Country),Table> Countries(Table coalition) =>
            coalition.SelectMany(team=>((Table)team.Value).Table("country").Tables
                .Select(country=>((string)team.Key,Country:country))).ToDictionary(
                    pair=>(pair.Item1,pair.Country.Id("id")),pair=>pair.Country);

        var source=Countries(original.Table("coalition"));
        var incoming=target is null ? source : Countries(Table.Parse("coalition="+target,"coalition",token));
        int added=0,removed=0;
        bool routes=false;
        var additions=new List<(string Key,Table Entry)>();
        try
        {
            foreach (var (location,country) in Countries(reviewed.Table("coalition")))
            {
                token.ThrowIfCancellationRequested();
                if (!source.TryGetValue(location,out var prior)) continue;
                foreach (var kind in new[]{"plane","helicopter","static"})
                {
                    var before=Groups(prior,kind);
                    var here=Groups(country,kind);
                    if (before.Count==0 && here.Count==0) continue;
                    var retained=here.Tables.ToDictionary(g=>g.Id("groupId"));
                    var restored=new Table();
                    bool Unchanged(Table g) => incoming.TryGetValue(location,out var next) &&
                        Groups(next,kind).Tables.Any(row=>row.Id("groupId")==g.Id("groupId") && Same(g,row));
                    foreach (var (index,value) in before)
                    {
                        var group=(Table)value;
                        if (!retained.Remove(group.Id("groupId"),out var local))
                        {
                            if (!ReviewableAircraft(kind,group) || !Unchanged(group)) return default;
                            removed+=group.Table("units").Count;
                            patch?.Removed.Add(group.Id("groupId"));
                            restored[index]=group;
                            continue;
                        }
                        restored[index]=local;
                        if (kind=="static" || group.GetValueOrDefault("dynSpawnTemplate") is not true ||
                            !ReviewableAircraft(kind,group) || !ReviewableAircraft(kind,local)) continue;
                        var units=local.Table("units");
                        int count=group.Table("units").Count;
                        var points=group.At(["route","points"]);
                        bool changed=!Same(points,local.At(["route","points"]));
                        if (!changed && units.Count<=count) continue;
                        if (!Unchanged(group)) return default;
                        patch?.Templates.Add(group.Id("groupId"),local);
                        for (long i=units.Count;i>count;i--)
                        {
                            var unit=units.Table(i);
                            if (unit.Text("skill")!="Client" || !PlainGroupFields(unit)) return default;
                            additions.Add(("unitId",unit));
                            units.Remove(i);
                            added++;
                        }
                        if (!changed) continue;
                        if (!ClientPoints(points,local.At(["route","points"]))) return default;
                        local.Table("route")["points"]=points;
                        routes=true;
                    }
                    foreach (var group in retained.Values)
                    {
                        if (!incoming.ContainsKey(location) || !ReviewableAircraft(kind,group) ||
                            !PlainGroupFields(group)) return default;
                        additions.Add(("groupId",group));
                        patch?.Added.Add((country.Id("id"),kind,group));
                        foreach (var unit in group.Table("units").Tables) additions.Add(("unitId",unit));
                        added+=group.Table("units").Count;
                    }
                    if (here.Keys.Any(k=>k is not long i || i<1 || i>here.Count)) return default;
                    if (!prior.ContainsKey(kind))
                    {
                        if (country.Table(kind).Count!=1) return default;
                        country.Remove(kind);
                    }
                    else
                    {
                        if (!country.ContainsKey(kind)) country[kind]=new Table();
                        country.Table(kind)["group"]=restored;
                    }
                }
            }
            if (added+removed==0 && !routes) return default;
            if (added>0)
            {
                var ids=new HashSet<(string,long)>();
                var names=new HashSet<string>(StringComparer.OrdinalIgnoreCase);
                foreach (var country in source.Values.Union(incoming.Values))
                foreach (var kind in new[]{"plane","helicopter","static","vehicle","ship"})
                foreach (var g in Groups(country,kind).Tables)
                {
                    ids.Add(("groupId",g.Id("groupId")));
                    names.Add(g.Text("name"));
                    foreach (var u in g.Table("units").Tables)
                    {
                        ids.Add(("unitId",u.Id("unitId")));
                        names.Add(u.Text("name"));
                    }
                }
                foreach (var (key,entry) in additions)
                    if (ids.Contains((key,entry.Id(key))) || names.Contains(entry.Text("name"))) return default;
            }
            return Protected(reviewed,ignoreFormations)==expected ? new(added,removed,routes) : default;
        }
        catch (InvalidDataException) { return default; }
    }

    private static bool ReviewableAircraft(string kind,Table group)
    {
        if (group.GetValueOrDefault("lateActivation") is true &&
            (kind=="static" || group.GetValueOrDefault("dynSpawnTemplate") is not true)) return false;
        var units=group.Table("units");
        return units.Count>0 && units.Tables.All(unit=>kind=="static"
            ? unit.GetValueOrDefault("category") is "Planes" or "Helicopters"
            : unit.GetValueOrDefault("skill") is "Player" or "Client");
    }

    // The spawn and its ordered tasks must survive. DCS can insert automatic options
    // and players can remove empty turning points from dynamic client templates.
    private static bool ClientPoints(Table before,Table after)
    {
        if (after.Count==0 || after.Count>before.Count || !PlainGroupFields(after)) return false;
        var path = new object[]{1L,"task","params","tasks"};
        var prior=before.At(path);
        var tasks=after.At(path);
        long n=1;
        for (long i=1;i<=tasks.Count;i++)
        {
            var task=tasks.Table(i);
            if (task.Id("number")!=i) return false;
            if (prior.TryGetValue(n,out var old))
            {
                var test=new Table();
                foreach (var (key,value) in task) test[key]=value;
                test["number"]=n;
                if (Same(old,test)) { n++; continue; }
            }
            if (task.GetValueOrDefault("auto") is not true || task.GetValueOrDefault("enabled") is not true ||
                task.Text("id")!="WrappedAction") return false;
            var action=task.At(["params","action"]);
            if (action.Text("id")!="Option" || action.Table("params").Id("name") is not (17 or 18 or 19 or 21 or 35))
                return false;
        }
        if (n!=prior.Count+1) return false;
        after.At([1L,"task","params"])["tasks"]=prior;
        if (!Same(before.Table(1L),after.Table(1L))) return false;
        long j=2;
        for (long i=2;i<=before.Count;i++)
        {
            var point=before.Table(i);
            if (Same(point,after.GetValueOrDefault(j))) { j++; continue; }
            if (point.Text("type")!="Turning Point" || point.Text("action")!="Turning Point") return false;
            var task=point.Table("task");
            if (task.Count!=2 || task.Text("id")!="ComboTask" || task.Table("params").Count!=1 ||
                task.At(["params","tasks"]).Count!=0) return false;
        }
        return j==after.Count+1;
    }
}
