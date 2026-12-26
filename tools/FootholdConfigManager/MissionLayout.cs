using System.Text.RegularExpressions;
using System.Globalization;
using Table = FootholdConfigManager.MissionCopyTable;

namespace FootholdConfigManager;

// Shared by the Publisher and desktop. Only the pinned author pair can supply layout blocks.
internal sealed partial class MissionLayout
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
    private readonly HashSet<long> taskZones = [];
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
            else if (k is "zoneId")
            {
                Check(v is long z && zones.ContainsKey(z),"Missing task zone.");
                taskZones.Add((long)v);
            }
        }
    }

    internal static string Protected(Table doc,bool ignoreFormations=false)
    {
        Table result=new();
        foreach (var (k,v) in doc)
            if ((!ignoreFormations || k is not FormationKey) &&
                k is not ("start_time" or "date" or "weather" or "forcedOptions" or "currentKey" or "maxDictId" or "map"
                or "pictureFileNameN" or "pictureFileNameServer" or "pictureFileNameR" or "pictureFileNameB"
                or "descriptionBlueTask" or "descriptionRedTask" or "descriptionNeutralsTask" or "descriptionText" or "sortie"))
                result.Add(k,v);
        return result.Fingerprint();
    }

    // Both releases have already passed the task, trigger and unit link checks.
    // A disappearance is a removal only if the release did not recycle its identities.
    private bool CanRetire(Group g,MissionLayout old)
    {
        var row=g.Value;
        string name=row.Text("name");
        if (g.Kind is "plane" or "helicopter" || !PlainGroupFields(row)) return false;
        bool template = g.Kind=="vehicle" && name.Equals(g.Side+" SAM",StringComparison.OrdinalIgnoreCase);
        if (template)
        {
            if (g.Side is not ("red" or "blue") || row.GetValueOrDefault("lateActivation") is not true ||
                row.GetValueOrDefault("hidden") is not true || row.Table("tasks").Count!=0 ||
                row.At(["route","points"]).Count!=1) return false;
            var point=row.At(["route","points",1L]);
            if (point["speed"] is not (0L or 0d) || point.At(["task","params","tasks"]).Count!=0) return false;
        }
        var retired=row.Table("units");
        var names=new HashSet<string>();
        foreach (var u in retired.Tables)
        {
            if (units.ContainsKey(u.Id("unitId")) || u.GetValueOrDefault("skill") is "Player" or "Client") return false;
            names.Add(u.Text("name"));
        }
        bool survivor=!template;
        foreach (var (id,n) in groups)
        {
            if (n.Value.Text("name")==name || n.Value.Table("units").Tables.Any(u=>names.Contains(u.Text("name")))) return false;
            if (template && n.Side==g.Side && n.Kind==g.Kind && old.groups.ContainsKey(id) &&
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

    internal const string FormationKey = "customFormations";
    internal sealed record FormationChange(string Name,Table? Before,Table After);
    internal sealed record FieldChange(string Name, object? Before, object? After);
    internal sealed record WaypointChange(long GroupId, string Name, string Side, long Country, long Index,
        object X, object Y, object? Type, bool SinglePoint, IReadOnlyList<FieldChange> Fields,
        HashSet<(long Id,string Type)> Units);
    internal sealed record WaypointEdit(int Start, int End, string Text);

    private static bool IsPortableWaypointProperty(string name, object? before, object? after) =>
        name.Length is > 0 and <= 80 && name.All(c => char.IsAsciiLetterOrDigit(c) || c == '_') &&
        !name.EndsWith("id", StringComparison.OrdinalIgnoreCase) &&
        name is not ("x" or "y" or "alt" or "alt_type" or "type" or "task" or "tasks" or "linkUnit"
            or "airdrome" or "helipad" or "group" or "unit" or "zone" or "properties") &&
        before is null or string or bool or long or double && after is null or string or bool or long or double &&
        (before is null || after is null || before.GetType() == after.GetType() ||
            before is long or double && after is long or double);

    // Compare records by identity. List order can change when a group moves to a different country.
    private static bool CheckGroup(Group old,Group next,List<WaypointChange> portable)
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
        var waypointFields = new SortedDictionary<long,List<FieldChange>>();
        void Walk(Table a,Table b)
        {
            foreach (var k in a.Keys.Union(b.Keys))
            {
                var left=a.GetValueOrDefault(k);
                var right=b.GetValueOrDefault(k);
                path.Add(k);
                if (left is Table x && right is Table y)
                {
                    // DCS can serialize the same numeric callsign slots as strings.
                    if (old.Kind is "plane" or "helicopter" && path is ["units",long,"callsign"] &&
                        x.Count==y.Count && x.Keys.Select(k=>k.ToString()).Distinct().Count()==x.Count &&
                        x.All(e=>Same(e.Value,y.GetValueOrDefault(e.Key) ??
                            (e.Key is "1" or "2" or "3" ? y.GetValueOrDefault(long.Parse((string)e.Key)) : null))))
                    {
                        path.RemoveAt(path.Count-1);
                        continue;
                    }
                    if (parked && path is ["route","points",1L,"task","params","tasks"] && !Same(x,y))
                        Check(AutoCap(x,y),"Changed client tasks.");
                    else Walk(x,y);
                }
                else if (!Equals(left,right))
                {
                    // Appended ground units are checked against the complete source roster in Compare.
                    if (old.Kind=="vehicle" && path is ["units",long] && left is null && right is Table)
                    {
                        path.RemoveAt(path.Count-1);
                        continue;
                    }
                    if (old.Kind == "vehicle" && path is ["route","points",long point,string property] &&
                        IsPortableWaypointProperty(property,left,right))
                    {
                        if (!waypointFields.TryGetValue(point,out var fields)) waypointFields.Add(point,fields=[]);
                        fields.Add(new(property,left,right));
                        path.RemoveAt(path.Count-1);
                        continue;
                    }
                    // Surface groups share the same coordinates and route geometry.
                    // Aircraft slots and task bodies retain their separate checks.
                    bool allowed = old.Kind switch
                    {
                        "vehicle" or "ship" or "static" when path is ["x" or "y"] or
                            ["units",long,"x" or "y" or "heading"] or ["route","points",long,"x" or "y" or "alt"]
                            => Relocated(left,right),
                        "ship" or "static" when path is ["route","points",long,string field] &&
                            field is not ("command" or "script") && IsPortableWaypointProperty(field,left,right) => moved=true,
                        "vehicle" or "ship" or "static" when path is ["route","points",long] &&
                            (left is null || right is null) && (left ?? right) is Table waypoint && PlainGroupFields(waypoint) &&
                            (!waypoint.ContainsKey("task") || waypoint.Table("task").Text("id")=="ComboTask" &&
                             waypoint.At(["task","params","tasks"]).Count==0)
                            => moved=true,
                        "vehicle" => path switch
                        {
                            ["units",long,"type"] => (left,right) is ("CHAP_MATV","CHAP_Atlet") or ("55G6 EWR","1L13 EWR"),
                            ["units",long,"livery_id"] => right is null or string,
                            ["units",long,"AddPropVehicle"] => left is null && right is Table props && props.Values.All(v=>v is bool),
                            ["route","points",long,"task","params","tasks",long,"params","action","params","channel"] =>
                                left is long && right is long && old.Value.At(path.Take(9)).Text("id")=="ActivateGCI",
                            _ => false
                        },
                        "static" => path is ["units",long,"tasks"] && left is null && right is Table { Count:0 },
                        "plane" or "helicopter" => path switch
                        {
                            ["units",1L,"alt"] or ["route","points",1L,"alt"] => parked &&
                                left is 0L or 0d && right is long or double &&
                                Equals(next.Value.At(["units",1L])["alt"],next.Value.At(["route","points",1L])["alt"]),
                            ["units",1L,"hardpoint_racks"] => parked && left is true && right is null,
                            ["units",long,"callsign"] => right is Table or long,
                            ["units",long,"livery_id"] => right is null or string,
                            ["units",long unit,"AddPropAircraft",string option] when left is null &&
                                old.Value.At(["units",unit]).Text("type") == "F-16C_50" => (option,right) switch
                            {
                                ("F16V_Flag",0L) or ("F16V_RWR" or "F16V_WarHUD",2L) or
                                ("F16V_CPD" or "F16V_ECM" or "F16V_Powerplant" or "F16V_ScabPlates" or
                                 "F16V_HelmetFront" or "F16V_CMDS" or "HelmetMountedDevice",1L) => true,
                                ("PilotGender",long) or ("AllowJHMCS" or "AirRefuelingProbeAdapter",bool) => true,
                                _ => false
                            },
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
        foreach (var (index,fields) in waypointFields)
        {
            var point = old.Value.At(["route","points",index]);
            // DCS stores a formation's action and template separately. Guard both when either changes.
            if (fields.Any(f => f.Name is "action" or "formation_template"))
                foreach (var name in new[] { "action", "formation_template" })
                    if (fields.All(f => f.Name != name))
                        fields.Add(new(name,point.GetValueOrDefault(name),point.GetValueOrDefault(name)));
            portable.Add(new(old.Value.Id("groupId"),old.Value.Text("name"),old.Side,old.Country,index,
                point["x"],point["y"],point.GetValueOrDefault("type"),
                old.Value.At(["route","points"]).Count==1,fields.ToArray(),
                old.Value.Table("units").Tables.Select(u=>(u.Id("unitId"),u.Text("type"))).ToHashSet()));
        }
        return moved;
    }

    internal static (int Moved,int Planes,int Vehicles,int Zones,bool FieldMerge,IReadOnlyList<WaypointChange> Waypoints,IReadOnlyList<FormationChange> Formations) Compare(Table a,Table b,Dictionary<string,string> keys,
        Func<Table>? sourceWarehouses=null,Func<Table>? targetWarehouses=null,bool scriptChanges=false,
        HashSet<long>? retiredUnits=null)
    {
        var old=new MissionLayout(a);
        var next=new MissionLayout(b);
        Check(old.staleAcls.SetEquals(next.staleAcls),"Changed unresolved carrier reference.");
        if (sourceWarehouses != null) old.CheckWarehouses(sourceWarehouses());
        if (targetWarehouses != null) next.CheckWarehouses(targetWarehouses());
        int moved=0,planes=0,vehicles=0,changedZones=0;
        bool relocated=false;
        List<WaypointChange> waypoints=[];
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
                Check(next.CanRetire(g,old),"Conflicting group removal: "+g.Value.Text("name"));
                retiredUnits?.UnionWith(g.Value.Table("units").Tables.Select(u=>u.Id("unitId")));
                relocated=true;
                continue;
            }
            Check(g.Side==n.Side && g.Kind==n.Kind && g.Value.Text("name")==n.Value.Text("name"),"Group identity changed.");
            var left=g.Value.Table("units");var right=n.Value.Table("units");
            if (left.Count!=right.Count)
            {
                Check(g.Kind=="vehicle" && right.Count>left.Count && left.Keys.All(right.ContainsKey),"Unit roster changed.");
                for (long i=left.Count+1; i<=right.Count; ++i)
                {
                    var extra=right.Table(i);
                    Check(!left.ContainsKey(i) && !old.units.ContainsKey(extra.Id("unitId")) &&
                        extra.GetValueOrDefault("skill") is not ("Client" or "Player") &&
                        PlainGroupFields(extra),"Invalid ground unit addition.");
                }
                vehicles++;
            }
            foreach (var (i,_) in left)
            {
                var u=left.Table(i);var v=right.Table(i);
                Check(u.Id("unitId")==v.Id("unitId") && u.Text("name")==v.Text("name") &&
                    Equals(u.GetValueOrDefault("skill"),v.GetValueOrDefault("skill")),"Unit or slot identity changed.");
            }
            relocated |= CheckGroup(g,n,waypoints);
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
            if (!next.zones.TryGetValue(id,out var newer))
            {
                Check(!next.zones.Values.Any(v=>v.Text("name")==z.Text("name")),"Reassigned zone identity.");
                changedZones++;
                continue;
            }
            if (Same(z,newer)) continue;
            Check(z.Id("type")==0 && z.Count==newer.Count && z.All(e=>e.Key is "x" or "y" or "radius" || Same(e.Value,newer.GetValueOrDefault(e.Key))),"Changed zone identity or shape.");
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
        var formations = CompareFormations(a,b,next,waypoints);
        Check(moved>0 || relocated || planes>0 || vehicles>0 || changedZones>0 || old.zones.Count!=next.zones.Count ||
            scriptChanges || addedFailures || waypoints.Count>0 ||
            formations.Any(f => !Same(f.Before,f.After)),"Expected a verified layout change.");
        foreach (var k in new[]{"trig","trigrules"})
            Check(Same(a.Table(k),b.Table(k),keys),"Unrelated trigger change.");
        foreach (var k in a.Keys.Union(b.Keys))
            if (!Blocks.Contains(k) && k is not (FormationKey or "failures" or "weather" or "forcedOptions" or "date" or "start_time" or "map" or "currentKey" or "maxDictId"))
                Check(Same(a.GetValueOrDefault(k),b.GetValueOrDefault(k)),"Unsupported author change: "+k);
        var portable = (waypoints.Count != 0 || formations.Count != 0) && keys.Count == 0 &&
            OnlyWaypointProperties(a,b,next,waypoints);
        return (moved,planes,vehicles,changedZones+next.zones.Keys.Except(old.zones.Keys).Count(),portable,waypoints.ToArray(),formations);
    }

    private static Dictionary<string,(long Index,Table Definition)> Formations(Table mission)
    {
        var names = new Dictionary<string,(long,Table)>(StringComparer.Ordinal);
        if (!mission.ContainsKey(FormationKey)) return names;
        var formations = mission.Table(FormationKey);
        Check(formations.Count <= 4096,"Too many custom formations.");
        foreach (var (key,value) in formations)
        {
            Check(key is long and > 0 && value is Table,"Invalid custom formation record.");
            var definition = (Table)value;
            var name = definition.Text("name");
            Check(name.Length is > 0 and <= 200 && !name.Any(char.IsControl) && definition.Count == 2 &&
                names.TryAdd(name,((long)key,definition)),"Invalid or duplicate custom formation name.");
            var positions = definition.Table("positions");
            Check(positions.Count is > 0 and <= 4096 && positions.Keys.All(k => k is long and > 0) &&
                positions.Tables.All(position => position.Count == 3 &&
                    position.GetValueOrDefault("x") is long or double && position.GetValueOrDefault("y") is long or double &&
                    position.GetValueOrDefault("heading") is long or double),"Invalid custom formation position data.");
        }
        return names;
    }

    private static IReadOnlyList<FormationChange> CompareFormations(Table before,Table after,MissionLayout target,
        IReadOnlyList<WaypointChange> changes)
    {
        var old = Formations(before);
        var next = Formations(after);
        Check(old.Keys.All(next.ContainsKey),"Removed custom formation definition.");
        var changed = next.Where(pair => !Same(old.GetValueOrDefault(pair.Key).Definition,pair.Value.Definition))
            .Select(pair => pair.Key).ToHashSet(StringComparer.Ordinal);
        if (changed.Count > 0)
        {
            var references = target.groups.Values.Where(group => group.Kind == "vehicle")
                .SelectMany(group => (group.Value.GetValueOrDefault("route") as Table)?.GetValueOrDefault("points") is Table points
                    ? points.Tables : []).Select(FormationName).OfType<string>().ToHashSet(StringComparer.Ordinal);
            Check(changed.IsSubsetOf(references),"Unreferenced custom formation change.");
        }
        foreach (var change in changes)
        {
            if (!change.Fields.Any(field => field.Name is "action" or "formation_template")) continue;
            var point = target.groups[change.GroupId].Value.At(["route","points",change.Index]);
            if (point.GetValueOrDefault("action") is not "Custom") continue;
            var name = FormationName(point);
            Check(name is not null && next.ContainsKey(name),"Missing custom formation definition for " + change.Name + ".");
            changed.Add(name!);
        }
        return changed.Order(StringComparer.Ordinal)
            .Select(name => new FormationChange(name,old.GetValueOrDefault(name).Definition,next[name].Definition)).ToArray();
    }

    private static string? FormationName(Table point) =>
        point.GetValueOrDefault("action") is "Custom" && point.GetValueOrDefault("formation_template") is string { Length: >0 } name
            ? name : null;

    private static bool OnlyWaypointProperties(Table before,Table after,MissionLayout target,IReadOnlyList<WaypointChange> changes)
    {
        var points = changes.Select(change => target.groups[change.GroupId].Value.At(["route","points",change.Index])).ToArray();
        var originalFormations = after.GetValueOrDefault(FormationKey);
        try
        {
            SetField(after,FormationKey,before.GetValueOrDefault(FormationKey));
            for (var i = 0; i < changes.Count; i++)
                foreach (var field in changes[i].Fields) SetField(points[i],field.Name,field.Before);
            return Protected(before) == Protected(after);
        }
        finally
        {
            SetField(after,FormationKey,originalFormations);
            for (var i = 0; i < changes.Count; i++)
                foreach (var field in changes[i].Fields) SetField(points[i],field.Name,field.After);
        }
    }

    internal static string ReviewedWaypointLayout(Table mission,IReadOnlyList<WaypointChange> changes)
    {
        var layout = new MissionLayout(mission);
        foreach (var change in changes)
        {
            if (!layout.groups.TryGetValue(change.GroupId,out var group)) continue;
            if (group.Value.GetValueOrDefault("route") is Table route &&
                route.GetValueOrDefault("points") is Table points && points.GetValueOrDefault(change.Index) is Table point)
                foreach (var field in change.Fields) SetField(point,field.Name,field.Before);
        }
        var retained = new Table();
        foreach (var (key,value) in mission)
            if (key is not FormationKey) retained.Add(key,value);
        return Protected(retained);
    }

    internal static string[] CheckCustomWaypointLayout(Table source,Table local,Action<Table,Table> checkAircraft,
        Dictionary<long,Table> aligned)
    {
        var old = new MissionLayout(source);
        var current = new MissionLayout(local);
        Check(local.Table("triggers").Count==1,"Unknown trigger fields.");
        AlignTemplates(old,current,aligned);
        foreach (var key in new[] {"failures","groundControl"})
            if (!Same(source.GetValueOrDefault(key),local.GetValueOrDefault(key)) && local.TryGetValue(key,out var value))
                Check(value is Table settings && PlainGroupFields(settings),"Invalid custom mission settings.");
        var oldUnits = old.groups.SelectMany(pair=>pair.Value.Value.Table("units").Tables
            .Select(unit=>(Id:unit.Id("unitId"), Group:pair.Key, Unit:unit))).ToDictionary(unit=>unit.Id);
        foreach (var (id,group) in current.groups)
        {
            if (old.groups.TryGetValue(id,out var stock))
                Check(stock.Side==group.Side && stock.Kind==group.Kind && stock.Value.Text("name")==group.Value.Text("name"),
                    "Conflicting group identity: "+stock.Value.Text("name")+".");
            Check(PlainGroupFields(group.Value.Where(pair=>!Same(pair.Value,stock?.Value.GetValueOrDefault(pair.Key)))),
                "Unverified code in a mission group.");
            foreach (var unit in group.Value.Table("units").Tables)
                if (oldUnits.TryGetValue(unit.Id("unitId"),out var prior))
                {
                    Check(prior.Group==id,"Reused unit identity.");
                    if (group.Kind is "plane" or "helicopter" && unit.Text("type")==prior.Unit.Text("type"))
                        checkAircraft(prior.Unit,unit);
                }
        }
        return old.groups.Where(pair=>!current.groups.ContainsKey(pair.Key)).Select(pair=>pair.Value.Value.Text("name"))
            .Concat(oldUnits.Values.Where(unit=>!current.units.ContainsKey(unit.Id)).Select(unit=>unit.Unit.Text("name")))
            .Distinct(StringComparer.Ordinal).ToArray();
    }

    private static bool PlainGroupFields(IEnumerable<KeyValuePair<object,object>> values) =>
        values.All(pair=>pair.Key is not ("command" or "script") &&
            !(pair.Key is "id" && pair.Value is "Script" or "ScriptFile" or "DoScript") &&
            (pair.Value is not Table child || PlainGroupFields(child)));

    private static void SetField(Table table,string name,object? value)
    {
        if (value is null) table.Remove(name);
        else table[name] = value;
    }

    internal static (WaypointEdit[] Edits,int ChangedWaypoints) MergeWaypointProperties(
        Table mission,string raw,IReadOnlyList<WaypointChange> changes,CancellationToken token,bool reviewOnly=false)
    {
        var layout = new MissionLayout(mission);
        var edits = new List<WaypointEdit>();
        var changed = 0;
        const string prefix = "waypoint=";
        foreach (var change in changes)
        {
            token.ThrowIfCancellationRequested();
            var description = $"{change.Name}, waypoint {change.Index}";
            Check(layout.groups.TryGetValue(change.GroupId,out var g) &&
                g.Side == change.Side && g.Kind == "vehicle" &&
                g.Value.Text("name") == change.Name, "Review ground waypoint: group identity differs for " + description + ".");
            Check(g!.Value.Table("units").Tables.Any(u=>change.Units.Contains((u.Id("unitId"),u.Text("type")))),
                "Review ground waypoint: unit identity differs for " + description + ".");
            var route = g.Value.GetValueOrDefault("route") as Table;
            var points = route?.GetValueOrDefault("points") as Table;
            var point = points?.GetValueOrDefault(change.Index) as Table;
            Check(point is not null && Equals(point.GetValueOrDefault("type"),change.Type) &&
                ((change.SinglePoint && points!.Count==1) || (Equals(point.GetValueOrDefault("x"),change.X) &&
                Equals(point.GetValueOrDefault("y"),change.Y))),
                "Review ground waypoint: position or type differs for " + description + ".");
            var wanted = new List<FieldChange>();
            foreach (var field in change.Fields)
            {
                var local = point!.GetValueOrDefault(field.Name);
                if (Equals(local,field.After)) continue;
                Check(Equals(local,field.Before),
                    $"Review ground waypoint conflict: {description}, field {field.Name}.");
                wanted.Add(field);
            }
            if (wanted.Count == 0) continue;
            if (reviewOnly) { changed++; continue; }

            var spans = Table.Parse(prefix + raw[point!.Start..point.End],"waypoint",token,captureRootFields:true).Fields;
            var offset = point.Start - prefix.Length;
            var add = new System.Text.StringBuilder();
            foreach (var field in wanted)
            {
                if (spans is not null && spans.TryGetValue(field.Name,out var existing))
                    edits.Add(field.After is null
                        ? new(offset+existing.Start,offset+existing.End,"")
                        : new(offset+existing.Left,offset+existing.Right,Literal(field.After)));
                else
                    add.Append('\n').Append('[').Append('"').Append(field.Name).Append('"')
                        .Append("] = ").Append(Literal(field.After!)).Append(',');
                SetField(point,field.Name,field.After);
            }
            if (add.Length != 0)
                edits.Add(new(point.Start+1,point.Start+1,add.Append('\n').ToString()));
            changed++;
        }
        return (edits.OrderBy(edit => edit.Start).ThenBy(edit => edit.End).ToArray(),changed);
    }

    internal sealed record FormationLiteral(FormationChange Change,string Text);

    internal static WaypointEdit[] MergeFormations(Table mission,IReadOnlyList<FormationLiteral> changes)
    {
        var definitions = Formations(mission);
        var current = mission.GetValueOrDefault(FormationKey) as Table;
        List<WaypointEdit> replacements=[];
        var additions = new System.Text.StringBuilder();
        var lastIndex = current?.Keys.OfType<long>().DefaultIfEmpty().Max() ?? 0;
        foreach (var (change,text) in changes)
        {
            var local = definitions.GetValueOrDefault(change.Name);
            if (Same(local.Definition,change.After)) continue;
            Check(Same(local.Definition,change.Before),"Review custom formation conflict: " + change.Name + ".");
            if (local.Definition is not null)
            {
                replacements.Add(new(local.Definition.Start,local.Definition.End,text));
                current![local.Index] = change.After;
            }
            else
            {
                Check(lastIndex < 999999999999999L,"Custom formation index exhausted.");
                var index = ++lastIndex;
                additions.Append('\n').Append('[').Append(index.ToString(CultureInfo.InvariantCulture))
                    .Append("] = ").Append(text).Append(',');
                var table = mission.GetValueOrDefault(FormationKey) as Table;
                if (table is null) mission[FormationKey] = table = new Table();
                Check(table.Count<4096,"Too many custom formations.");
                table[index] = change.After;
            }
        }
        if (additions.Length > 0)
        {
            var insert = current?.Start + 1 ?? mission.Start + 1;
            var text = current is not null ? additions.Append('\n').ToString()
                : "\n[\"" + FormationKey + "\"] = {" + additions + "\n},\n";
            replacements.Add(new(insert,insert,text));
        }
        return replacements.ToArray();
    }

    private static string Literal(object value)
    {
        if (value is string text) return string.Concat('"',text,'"');
        if (value is bool enabled) return enabled ? "true" : "false";
        if (value is long integer) return integer.ToString(CultureInfo.InvariantCulture);
        var number = ((double)value).ToString("R",CultureInfo.InvariantCulture);
        return number.IndexOfAny(['.','E','e']) < 0 ? number + ".0" : number;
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
