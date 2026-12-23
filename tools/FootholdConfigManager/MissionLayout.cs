using System.Text.RegularExpressions;
using Table = FootholdConfigManager.MissionCopyTable;

namespace FootholdConfigManager;

// Shared by the Publisher and desktop. Only the pinned author pair can supply layout blocks.
internal sealed class MissionLayout
{
    internal static readonly string[] Blocks = ["coalitions","coalition","triggers","trig","trigrules"];
    internal static void CheckMap(Table a,Table b,IDictionary<string,string> scripts,string rename,Dictionary<string,string> keys)
    {
        Check(a.Count==b.Count && keys.Keys.All(k=>scripts.ContainsKey(k) && !b.ContainsKey(k))
            && keys.Values.Distinct().Count()==keys.Count && keys.Values.All(k=>!a.ContainsKey(k) &&
                Regex.IsMatch(k,@"^ResKey_Action_[0-9]+\z")),"Invalid script key replacements.");
        foreach (var (k,script) in scripts)
            Check(a.Text(k)==script && a.Values.Count(v=>string.Equals(v as string,script,StringComparison.OrdinalIgnoreCase))==1,
                "Unknown or repeated script binding.");
        foreach (string k in a.Keys)
        {
            string value=k==rename ? "Moose_Foothold.lua" : a.Text(k);
            Check(b.Text(keys.GetValueOrDefault(k,k))==value,"Unexpected mapResource change.");
            if (value.EndsWith(".lua",StringComparison.OrdinalIgnoreCase))
                Check(scripts.ContainsKey(k) && b.Values.Count(v=>string.Equals(v as string,value,StringComparison.OrdinalIgnoreCase))==1,
                    "Unverified script resource.");
        }
    }
    private sealed record Group(string Side, long Country, string Kind, Table Value);
    private readonly Dictionary<long,Group> groups = [];
    private readonly Dictionary<long,string> units = [];
    private readonly Dictionary<long,Table> zones = [];
    private readonly Dictionary<long,string> sides = [];
    private static void Check(bool ok,string reason)
    {
        if (!ok) throw new InvalidDataException(reason);
    }
    private static long Identity(Table item,string key,HashSet<string> names)
    {
        long id=item.Id(key);
        string name=item.Text("name");
        Check(id>0 && !string.IsNullOrWhiteSpace(name) && names.Add(name),"Invalid or duplicate "+key+" or name.");
        Check(item["x"] is long or double && item["y"] is long or double,"Invalid coordinates on "+name);
        return id;
    }
    private readonly HashSet<(long Ship,long Unit)> staleAcls = [];
    private MissionLayout(Table doc)
    {
        HashSet<string> gn=[], un=[], zn=[];
        HashSet<long> countries=[];
        foreach (var (side,list) in doc.Table("coalitions"))
            foreach (long country in ((Table)list).Values)
                Check(sides.TryAdd(country,(string)side),"Duplicate country membership.");
        foreach (string side in doc.Table("coalition").Keys)
        foreach (var country in doc.At(["coalition",side,"country"]).Tables)
        {
            long id=country.Id("id");
            Check(countries.Add(id) && sides.GetValueOrDefault(id)==side,"Invalid coalition membership.");
            foreach (string kind in country.Keys)
            {
                if (kind is "id" or "name") continue;
                Check(kind is "vehicle" or "plane" or "helicopter" or "static" or "ship","Unknown category.");
                foreach (var g in country.At([kind,"group"]).Tables)
                {
                    Check(groups.TryAdd(Identity(g,"groupId",gn),new(side,id,kind,g)) && g.Table("units").Count>0,"Invalid group.");
                    foreach (var u in g.Table("units").Tables)
                        Check(units.TryAdd(Identity(u,"unitId",un),side) && u.Text("type").Length>0
                            && (!u.ContainsKey("heading") || u["heading"] is long or double),"Invalid unit.");
                    if (g.GetValueOrDefault("route") is Table route && route.GetValueOrDefault("points") is Table points)
                        foreach (var p in points.Tables)
                            Check(p["x"] is long or double && p["y"] is long or double,"Invalid waypoint.");
                }
            }
        }
        foreach (var z in doc.At(["triggers","zones"]).Tables)
        {
            Check(zones.TryAdd(Identity(z,"zoneId",zn),z),"Duplicate zone.");
            if (z.Id("type")==0) Check(z["radius"] is >0L or >0d,"Invalid zone radius.");
            else Check(z.Id("type")==2 && z.Table("verticies").Count==4 &&
                z.Table("verticies").Tables.All(p=>p["x"] is long or double && p["y"] is long or double),"Invalid polygon.");
        }
        foreach (var g in groups.Values)
        {
            Links(g.Value.GetValueOrDefault("route") as Table,null);
            Links(g.Value.GetValueOrDefault("tasks") as Table,null,g.Kind=="ship" ? g.Value.Id("groupId") : null);
            foreach (var u in g.Value.Table("units").Tables)
                if (u.ContainsKey("linkUnit")) Check(units.ContainsKey(u.Id("linkUnit")),"Missing linked unit.");
        }
        foreach (var tr in doc.Table("trigrules").Tables)
        foreach (var key in new[]{"actions","rules"})
        foreach (var e in tr.Table(key).Tables)
        {
            if (e.ContainsKey("zone") && (key=="actions" || e.Text("predicate").Contains("zone")))
                Check(zones.ContainsKey(e.Id("zone")),"Missing trigger zone.");
            if (e.ContainsKey("unit")) Check(units.ContainsKey(e.Id("unit")),"Missing trigger unit.");
            if (e.ContainsKey("group")) Check(groups.ContainsKey(e.Id("group")),"Missing trigger group.");
        }
    }

    internal void CheckWarehouses(Table warehouses)
    {
        foreach (long id in warehouses.Keys)
        {
            var owner=warehouses.Table(id).Text("coalition").ToLowerInvariant().TrimEnd('s');
            Check(units.TryGetValue(id,out var side) && side.TrimEnd('s')==owner,"Invalid warehouse attachment: "+id);
        }
    }

    private void Links(Table? t,object? task,long? ship=null,bool aclsParams=false)
    {
        if (t is null) return;
        if (t.TryGetValue("id",out var action)) task=action;
        foreach (var (k,v) in t)
        {
            if (v is Table sub) Links(sub,task,ship,ship.HasValue && k is "params" && t.GetValueOrDefault("id") is "ActivateACLS");
            // Only a pre-existing, identical ship ACLS reference may remain unresolved.
            else if (aclsParams && k is "unitId" && v is long missing && missing>0 && !units.ContainsKey(missing))
                staleAcls.Add((ship!.Value,missing));
            else if (k is "groupId" && task is not "EPLRS") Check(v is long id && groups.ContainsKey(id),"Missing task group.");
            else if (k is "unitId" or "linkUnit" or "linkUnitId" or "helipadId") Check(v is long u && units.ContainsKey(u),"Missing task unit: "+v);
            else if (k is "zoneId") Check(v is long z && zones.ContainsKey(z),"Missing task zone.");
        }
    }

    internal static string Protected(Table doc)
    {
        Table result=new();
        foreach (var (k,v) in doc)
            if (k is not ("start_time" or "date" or "weather" or "forcedOptions" or "currentKey" or "maxDictId" or "map"
                or "pictureFileNameN" or "pictureFileNameServer" or "pictureFileNameR" or "pictureFileNameB"
                or "descriptionBlueTask" or "descriptionRedTask" or "descriptionNeutralsTask" or "descriptionText" or "sortie"))
                result.Add(k,v);
        return result.Fingerprint();
    }

    // A hidden, idle SAM template may retire only when a more specific
    // template with the same lead type survives on the same side.
    private bool RetiredTemplate(Group g,MissionLayout old)
    {
        var row=g.Value;
        string name=row.Text("name");
        if (g.Kind!="vehicle" || g.Side is not ("red" or "blue") ||
            !name.Equals(g.Side+" SAM",StringComparison.OrdinalIgnoreCase) ||
            row.GetValueOrDefault("lateActivation") is not true || row.GetValueOrDefault("hidden") is not true ||
            row.Table("tasks").Count!=0 || row.At(["route","points"]).Count!=1) return false;
        var point=row.At(["route","points",1L]);
        if (point["speed"] is not (0L or 0d) || point.At(["task","params","tasks"]).Count!=0) return false;
        var retired=row.Table("units");
        var names=new HashSet<string>();
        foreach (var u in retired.Tables)
        {
            if (units.ContainsKey(u.Id("unitId")) || u.GetValueOrDefault("skill") is "Player" or "Client") return false;
            names.Add(u.Text("name"));
        }
        bool survivor=false;
        foreach (var (id,n) in groups)
        {
            if (n.Value.Text("name")==name || n.Value.Table("units").Tables.Any(u=>names.Contains(u.Text("name")))) return false;
            if (n.Side==g.Side && n.Kind==g.Kind && old.groups.ContainsKey(id) &&
                n.Value.GetValueOrDefault("lateActivation") is true &&
                n.Value.Text("name").StartsWith(name+" ",StringComparison.OrdinalIgnoreCase) &&
                n.Value.At(["units",1L]).Text("type")==retired.Table(1L).Text("type")) survivor=true;
        }
        return survivor;
    }

    // DCS can regenerate automatic CAP tasks when a parked client changes country.
    // Keep the existing EPLRS action and reject arbitrary task replacements.
    private static bool AutoCap(Table before,Table after)
    {
        if (before.Count!=1 || after.Count<=1) return false;
        var initial=before.Table(1L);
        if (initial["auto"] is not true || initial["enabled"] is not true || initial.Text("id")!="WrappedAction" ||
            initial.At(["params","action"]).Text("id")!="EPLRS") return false;
        int retained=0;
        for (long i=1;i<=after.Count;i++)
        {
            var task=after.Table(i);
            if (task["auto"] is not true || task["enabled"] is not true || task.Id("number")!=i) return false;
            var p=task.Table("params");
            if (task.Text("id")=="EngageTargets")
            {
                if (task.Count!=6 || task.Text("key")!="CAP" || p.Count!=2 || p["priority"] is not long ||
                    p.Table("targetTypes").Count!=1 || p.Table("targetTypes").Text(1L)!="Air") return false;
                continue;
            }
            if (task.Count!=5 || task.Text("id")!="WrappedAction" || p.Count!=1) return false;
            var action=p.Table("action");
            if (Same(initial.Table("params"),p)) retained++;
            else if (action.Count!=2 || action.Text("id")!="Option" || action.Table("params")["name"] is not long ||
                action.Table("params").Keys.Any(k=>k is not ("name" or "value" or "targetTypes" or "noTargetTypes"))) return false;
        }
        return retained==1;
    }

    // Compare records by identity. List order can change when a group moves to a different country.
    private static bool CheckGroup(Group old,Group next)
    {
        bool moved=false;
        bool Relocated(object? left,object? right)
        {
            moved=true;
            return left is long or double && right is long or double;
        }
        bool parked=old.Kind=="plane" && old.Country!=next.Country && old.Value.GetValueOrDefault("task") is "CAP"
            && old.Value.Table("units").Count==1 && old.Value.At(["units",1L]).GetValueOrDefault("skill") is "Client"
            && old.Value.At(["route","points",1L]).GetValueOrDefault("type") is "TakeOffParking";
        List<object> path=[];
        void Walk(Table a,Table b)
        {
            foreach (var k in a.Keys.Union(b.Keys))
            {
                var left=a.GetValueOrDefault(k);
                var right=b.GetValueOrDefault(k);
                path.Add(k);
                if (left is Table x && right is Table y)
                {
                    if (parked && path is ["route","points",1L,"task","params","tasks"] && !Same(x,y))
                        Check(AutoCap(x,y),"Changed client tasks.");
                    else Walk(x,y);
                }
                else if (!Equals(left,right))
                {
                    bool allowed = old.Kind switch
                    {
                        "vehicle" => path switch
                        {
                            ["x" or "y"] or ["units",long,"x" or "y" or "heading"] or
                            ["route","points",long,"x" or "y" or "alt"] =>
                                Relocated(left,right),
                            ["units",long,"type"] => (left,right) is ("CHAP_MATV","CHAP_Atlet") or ("55G6 EWR","1L13 EWR"),
                            ["units",long,"livery_id"] => right is null or string,
                            ["units",long,"AddPropVehicle"] => left is null && right is Table props && props.Values.All(v=>v is bool),
                            ["route","points",long,"task","params","tasks",long,"params","action","params","channel"] =>
                                left is long && right is long && old.Value.At(path.Take(9)).Text("id")=="ActivateGCI",
                            _ => false
                        },
                        "plane" or "helicopter" => path switch
                        {
                            ["units",1L,"alt"] or ["route","points",1L,"alt"] => parked &&
                                left is 0L or 0d && right is long or double &&
                                Equals(next.Value.At(["units",1L])["alt"],next.Value.At(["route","points",1L])["alt"]),
                            ["units",1L,"hardpoint_racks"] => parked && left is true && right is null,
                            ["units",long,"callsign"] => right is Table or long,
                            ["units",long,"livery_id"] => right is null or string,
                            ["units",long,"AddPropAircraft","PilotGender"] => right is long,
                            ["units",long,"AddPropAircraft","AllowJHMCS" or "AirRefuelingProbeAdapter"] => right is bool,
                            _ => false
                        },
                        _ => false
                    };
                    Check(allowed,"Unsupported change to "+old.Value.Text("name")+" / "+string.Join(".",path));
                }
                path.RemoveAt(path.Count-1);
            }
        }
        Walk(old.Value,next.Value);
        return moved;
    }

    internal static (int Moved,int Planes,int Vehicles,int Zones) Compare(Table a,Table b,Dictionary<string,string> keys,
        Func<Table>? sourceWarehouses=null,Func<Table>? targetWarehouses=null)
    {
        var old=new MissionLayout(a);
        var next=new MissionLayout(b);
        Check(old.staleAcls.SetEquals(next.staleAcls),"Changed unresolved carrier reference.");
        if (sourceWarehouses != null) old.CheckWarehouses(sourceWarehouses());
        if (targetWarehouses != null) next.CheckWarehouses(targetWarehouses());
        int moved=0,planes=0,vehicles=0,changedZones=0;
        bool relocated=false,resized=false;
        Check(a.Table("triggers").Count==1 && b.Table("triggers").Count==1,"Unknown trigger fields.");
        foreach (var side in a.Table("coalition").Keys.Union(b.Table("coalition").Keys))
        {
            var left=a.Table("coalition").Table(side);
            var right=b.Table("coalition").Table(side);
            foreach (var k in left.Keys.Union(right.Keys))
                if (k is not "country") Check(Same(left.GetValueOrDefault(k),right.GetValueOrDefault(k)),"Changed coalition settings.");
        }
        foreach (var (id,side) in old.sides)
            Check(!next.sides.TryGetValue(id,out var newer) || side==newer,"Country changed sides.");
        foreach (var (id,g) in old.groups)
        {
            if (!next.groups.TryGetValue(id,out var n))
            {
                Check(next.RetiredTemplate(g,old),"Removed group: "+g.Value.Text("name"));
                continue;
            }
            Check(g.Side==n.Side && g.Kind==n.Kind && g.Value.Text("name")==n.Value.Text("name"),"Group identity changed.");
            var left=g.Value.Table("units");var right=n.Value.Table("units");
            Check(left.Count==right.Count,"Unit roster changed.");
            foreach (var (i,_) in left)
            {
                var u=left.Table(i);var v=right.Table(i);
                Check(u.Id("unitId")==v.Id("unitId") && u.Text("name")==v.Text("name") &&
                    Equals(u.GetValueOrDefault("skill"),v.GetValueOrDefault("skill")),"Unit or slot identity changed.");
            }
            relocated |= CheckGroup(g,n);
            if (g.Country!=n.Country) moved++;
        }
        foreach (var (id,n) in next.groups)
        {
            if (old.groups.ContainsKey(id)) continue;
            Check(n.Value.GetValueOrDefault("lateActivation") is true &&
                n.Value.Table("units").Tables.All(u=>u.GetValueOrDefault("skill") is not ("Player" or "Client")),"Unexpected active addition.");
            if (n.Kind=="vehicle")
            {
                Check(n.Side is "red" or "blue" && n.Value.Text("name").StartsWith(n.Side+" SAM ",StringComparison.OrdinalIgnoreCase),
                    "Unsupported ground addition.");
                vehicles++;
            }
            else
            {
                Check(n.Kind=="plane" && n.Side=="red" && n.Value.Text("task")=="CAP" &&
                    n.Value.Text("name").StartsWith("RED_",StringComparison.Ordinal),"Unsupported group addition.");
                planes++;
            }
        }
        foreach (var (id,z) in old.zones)
        {
            if (!next.zones.TryGetValue(id,out var newer)) throw new InvalidDataException("Removed zone: "+z.Text("name"));
            if (Same(z,newer)) continue;
            Check(z.Id("type")==0 && z.Count==newer.Count && z.All(e=>e.Key is "x" or "y" or "radius" || Same(e.Value,newer.GetValueOrDefault(e.Key))),"Changed zone identity or shape.");
            resized |= !Same(z["radius"],newer["radius"]);
            changedZones++;
        }
        foreach (var (id,z) in next.zones)
            if (!old.zones.ContainsKey(id)) Check(z.Id("type")==0,"Unsupported new polygon.");
        // The editor can append disabled aircraft failures on save. Never copy them to the player.
        bool addedFailures=!Same(a.GetValueOrDefault("failures"),b.GetValueOrDefault("failures"));
        if (addedFailures)
        {
            var before=a.Table("failures");
            var after=b.Table("failures");
            Check(before.All(p=>Same(p.Value,after.GetValueOrDefault(p.Key))),"Changed or removed failure.");
            foreach (var id in after.Keys.Except(before.Keys))
            {
                var failure=after.Table(id);
                Check(failure.GetValueOrDefault("enable") is false &&
                    Equals(failure.GetValueOrDefault("id",id),id),"Unexpected new failure.");
            }
        }
        Check(moved>0 || relocated || resized || addedFailures,"Expected a verified layout change.");
        foreach (var k in new[]{"trig","trigrules"})
            Check(Same(a.Table(k),b.Table(k),keys),"Unrelated trigger change.");
        foreach (var k in a.Keys.Union(b.Keys))
            if (!Blocks.Contains(k) && k is not ("failures" or "weather" or "forcedOptions" or "date" or "start_time" or "map" or "currentKey" or "maxDictId"))
                Check(Same(a.GetValueOrDefault(k),b.GetValueOrDefault(k)),"Unsupported author change: "+k);
        return (moved,planes,vehicles,changedZones+next.zones.Count-old.zones.Count);
    }

    internal static bool Same(object? a, object? b, Dictionary<string,string>? keys=null)
    {
        if (a is Table left && b is Table right)
            return left.Count==right.Count && left.All(p=>Same(p.Value,right.GetValueOrDefault(p.Key),keys));
        if (keys?.Count>0 && a is string text && !Equals(a,b))
            return Equals(Regex.Replace(text,@"\bResKey_Action_[0-9]+\b",m=>keys.GetValueOrDefault(m.Value,m.Value)),b);
        return Equals(a,b);
    }
}
