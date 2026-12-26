using System.Text.RegularExpressions;
using Table = FootholdConfigManager.MissionCopyTable;
using Edit = FootholdConfigManager.MissionCopyPlan.Edit;

namespace FootholdConfigManager;

internal sealed partial class MissionLayout
{
    // Match standalone templates that an earlier approved copy renumbered to avoid local IDs.
    // This is a disposable validation index. Never change the actual source or local IDs.
    private static void AlignTemplates(MissionLayout old,MissionLayout current,Dictionary<long,Table> aligned)
    {
        var named=current.groups.Values.ToDictionary(g=>g.Value.Text("name"),StringComparer.Ordinal);
        long high=old.groups.Keys.Concat(old.units.Keys).DefaultIfEmpty().Max();
        bool Match(long prior,long now) => prior==now || now>high &&
            (current.groups.ContainsKey(prior) || current.units.ContainsKey(prior));
        foreach (var (id,g) in old.groups.ToArray())
        {
            if (g.Kind is not ("plane" or "vehicle") || g.Value.GetValueOrDefault("lateActivation") is not true ||
                !named.TryGetValue(g.Value.Text("name"),out var copy) || g.Kind!=copy.Kind ||
                g.Side!=copy.Side || g.Country!=copy.Country) continue;
            var target=copy.Value.Id("groupId");
            var units=g.Value.Table("units");
            var actual=copy.Value.Table("units");
            if (id==target && units.All(k=>actual.GetValueOrDefault(k.Key) is Table u &&
                u.Id("unitId")==((Table)k.Value).Id("unitId"))) continue;
            if (!Match(id,target) || units.Count!=actual.Count || g.Value.Count!=copy.Value.Count ||
                !g.Value.All(k=>k.Key is "groupId" or "units" || Same(k.Value,copy.Value.GetValueOrDefault(k.Key)))) continue;
            if (!units.All(k=>actual.GetValueOrDefault(k.Key) is Table u && k.Value is Table prior &&
                prior.GetValueOrDefault("skill") is not ("Player" or "Client") && prior.Count==u.Count &&
                Match(prior.Id("unitId"),u.Id("unitId")) &&
                prior.All(p=>p.Key is "unitId" || Same(p.Value,u.GetValueOrDefault(p.Key))))) continue;
            old.groups.Remove(id);
            old.groups.Add(target,copy);
            aligned.Add(id,copy.Value);
        }
    }

    // The verified release can append ground units. Preserve local rows in their original order.
    private static string? MergeGroundUnits(Table prior,Table actual,Table incoming,string raw,string text)
    {
        if (Same(prior,incoming)) return null;
        if (Same(prior,actual)) return text[incoming.Start..incoming.End];
        var rows=actual.Tables.ToDictionary(u=>u.Id("unitId"));
        var changes=new Dictionary<long,Table>();
        foreach (var (index,value) in incoming)
        {
            var unit=(Table)value;
            var id=unit.Id("unitId");
            if (prior.TryGetValue(index,out var before))
            {
                if (rows.TryGetValue(id,out var local) && Same(local,before) && !Same(before,unit))
                    changes[id]=unit;
            }
            else if (rows.TryGetValue(id,out var existing))
                Check(Same(existing,unit),"Reused unit identity.");
            else rows[id]=changes[id]=unit;
        }
        return changes.Count==0 ? null : ArrayLiteral(rows.Select(row=>changes.TryGetValue(row.Key,out var change)
            ? text[change.Start..change.End] : raw[row.Value.Start..row.Value.End]));
    }

    internal static (int Added,int Changed,int Remapped) MergeGroups(Table source,Table local,string raw,string block,List<Edit> edits,
        List<string> kept,HashSet<long> remapped,CancellationToken token,IReadOnlyDictionary<long,Table> aligned,
        HashSet<long> retiredUnits)
    {
        int added=0,changed=0,reassigned=0;
        var old=new MissionLayout(source);
        var current=new MissionLayout(local);
        var text="coalition="+block;
        var target=new Dictionary<long,Group>();
        var countries=new Dictionary<long,Table>();
        var incoming=Table.Parse(text,"coalition",token);
        foreach (var (side,team) in incoming)
        foreach (var country in ((Table)team).Table("country").Tables)
        foreach (var kind in country.Keys.OfType<string>().Except(["id","name"]))
        foreach (var g in country.At([kind,"group"]).Tables)
            target.Add(g.Id("groupId"),new((string)side,country.Id("id"),kind,g));
        foreach (var side in local.Table("coalition").Tables)
        foreach (var country in side.Table("country").Tables)
            countries.Add(country.Id("id"),country);

        var final=current.groups.ToDictionary(e=>e.Key,e=>(Group:e.Value,Literal:(string?)null));
        var touched=new HashSet<(long,string)>();
        string AssignId(string literal,Table row,string key,long assigned)
        {
            long n=row.Id(key);
            if (n==assigned) return literal;
            var pattern=new Regex(@"(\["""+key+@"""\]\s*=\s*)"+n+@"\b");
            Check(Regex.Matches(literal,@"\b"+n+@"\b").Count==1 && pattern.Matches(literal).Count==1,
                "Incoming ID has additional references.");
            row[key]=assigned;
            remapped.Add(n);
            return pattern.Replace(literal,m=>m.Groups[1].Value+assigned);
        }
        foreach (var (original,before) in old.groups)
        {
            target.TryGetValue(original,out var next);
            if (next!=null && next.Country==before.Country && Same(before.Value,next.Value)) continue;
            if (aligned.TryGetValue(original,out var matched))
            {
                // This template was matched in full, apart from the IDs assigned in an earlier copy.
                var assigned=matched.Id("groupId");
                touched.Add((before.Country,before.Kind));
                if (next==null) final.Remove(assigned);
                else
                {
                    var replacement=AssignId(text[next.Value.Start..next.Value.End],next.Value,"groupId",assigned);
                    foreach (var (i,unit) in matched.Table("units"))
                        replacement=AssignId(replacement,next.Value.Table("units").Table(i),"unitId",((Table)unit).Id("unitId"));
                    final[assigned]=(next,replacement);
                    touched.Add((next.Country,next.Kind));
                }
                changed++;
                continue;
            }
            var id=original;
            if (!current.groups.TryGetValue(id,out var here) || here.Country!=before.Country || !Same(before.Value,here.Value))
            {
                kept.Add(before.Value.Text("name"));
                if (here==null || next==null) continue;
                // Country transfers and ground units can change independently of a local route.
                var destination=here.Country==before.Country ? next.Country : here.Country;
                string? literal=null;
                if (before.Kind=="vehicle")
                {
                    var prior=before.Value.Table("units");
                    var units=next.Value.Table("units");
                    var actual=here.Value.Table("units");
                    var merged=MergeGroundUnits(prior,actual,units,raw,text);
                    if (merged!=null)
                    {
                        literal=raw[here.Value.Start..actual.Start]+merged+raw[actual.End..here.Value.End];
                        here.Value["units"]=Table.Parse("units="+merged,"units",token);
                    }
                }
                if (destination!=here.Country || literal!=null)
                {
                    changed++;
                    final[id]=(here with { Country=destination },literal);
                    touched.Add((here.Country,here.Kind));
                    touched.Add((destination,here.Kind));
                }
                continue;
            }
            changed++;
            touched.Add((before.Country,before.Kind));
            if (next==null) final.Remove(id);
            else
            {
                final[id]=(next,text[next.Value.Start..next.Value.End]);
                touched.Add((next.Country,next.Kind));
            }
        }

        // A newly added release group can collide with a player's additions. Only change
        // standalone definitions, then check every incoming reference and the finished graph.
        var used=current.groups.Keys.Concat(current.units.Keys).ToHashSet();
        long fresh=used.Concat(old.groups.Keys).Concat(target.Keys).Concat(target.Values
            .SelectMany(g=>g.Value.Table("units").Tables.Select(u=>u.Id("unitId")))).DefaultIfEmpty().Max()+1;
        foreach (var id in target.Keys.Except(old.groups.Keys).Order())
        {
            var next=target[id];
            string literal=text[next.Value.Start..next.Value.End];
            void Resolve(Table row,string key)
            {
                long n=row.Id(key);
                if (!used.Contains(n)) return;
                // The verified release can reuse a source unit ID for a group and vice versa.
                if (key=="groupId" ? old.units.ContainsKey(n) && !current.groups.ContainsKey(n)
                    : old.groups.ContainsKey(n) && !current.units.ContainsKey(n)) return;
                literal=AssignId(literal,row,key,fresh++);
                reassigned++;
            }
            Resolve(next.Value,"groupId");
            foreach (var u in next.Value.Table("units").Tables) Resolve(u,"unitId");
            final.Add(next.Value.Id("groupId"),(next,literal));
            added++;
            touched.Add((next.Country,next.Kind));
        }
        if (remapped.Count!=0)
        {
            var refs=new Regex(@"\[""(?:groupId|unitId|missionUnitId|linkUnit|linkUnitId|helipadId|unit|group)""\]\s*=\s*(?:"+
                string.Join("|",remapped)+@")\b");
            Check(!final.Values.Any(e=>e.Literal!=null && refs.IsMatch(e.Literal)),"Incoming ID has additional references.");
        }
        Dictionary<long,List<string>> created=[];
        foreach (var (cid,kind) in touched)
        {
            token.ThrowIfCancellationRequested();
            var owner=final.Values.FirstOrDefault(e=>e.Group.Country==cid).Group?.Side;
            if (owner!=null) Check(current.sides.GetValueOrDefault(cid)==owner,"Country changed sides.");
            if (!countries.TryGetValue(cid,out var country))
            {
                // A country may be listed on the coalition but have no groups yet.
                var side=current.sides[cid];
                var author=incoming.At([side,"country"]).Tables.Single(c=>c.Id("id")==cid);
                var list=local.At(["coalition",side,"country"]);
                var index=list.Keys.Cast<long>().DefaultIfEmpty().Max()+1;
                country=new Table { ["id"]=cid,["name"]=author.Text("name") };
                list.Add(index,country);
                countries.Add(cid,country);
                created.Add(cid,["["+index+"]={[\"id\"]="+cid+",[\"name\"]="+Literal(country.Text("name"))+","]);
            }
            var merged=new Table();
            var literals=new List<string>();
            foreach (var (g,literal) in final.Values.Where(v=>v.Group.Country==cid && v.Group.Kind==kind))
            {
                merged.Add((long)merged.Count+1,g.Value);
                literals.Add(literal ?? raw[g.Value.Start..g.Value.End]);
            }
            var body=ArrayLiteral(literals);
            if (country.ContainsKey(kind))
            {
                var bucket=country.At([kind,"group"]);
                edits.Add(new(bucket.Start,bucket.End,body));
            }
            else
            {
                var category="[\""+kind+"\"]={[\"group\"]="+body+"},";
                if (created.TryGetValue(cid,out var parts)) parts.Add(category);
                else edits.Add(new(country.Start+1,country.Start+1,category));
                country[kind]=new Table();
            }
            country.Table(kind)["group"]=merged;
        }
        foreach (var (id,parts) in created)
        {
            var position=local.At(["coalition",current.sides[id],"country"]).Start+1;
            edits.Add(new(position,position,string.Concat(parts)+"},"));
        }
        var mergedLayout=new MissionLayout(local);
        Check(mergedLayout.staleAcls.IsSubsetOf(current.staleAcls),"New unresolved carrier reference.");
        // A custom copy may keep a changed group or have assigned it different IDs.
        retiredUnits.UnionWith(current.units.Keys.Except(mergedLayout.units.Keys));
        return (added,changed,reassigned);
    }

    private static string ArrayLiteral(IEnumerable<string> values) =>
        "{" + string.Concat(values.Select((text,i)=>"\n["+(i+1)+"]="+text+",")) + "\n}";

    internal static int MergeZones(Table source,Table local,string raw,string block,HashSet<long> referenced,
        List<Edit> edits,List<string> kept,CancellationToken token)
    {
        var layout=new MissionLayout(local);
        var original=source.At(["triggers","zones"]).Tables.ToDictionary(z=>z.Id("zoneId"));
        var text="triggers="+block;
        var target=Table.Parse(text,"triggers",token).Table("zones").Tables.ToDictionary(z=>z.Id("zoneId"));
        var table=local.At(["triggers","zones"]);
        var rows=table.OrderBy(e=>(long)e.Key).Select(e=>(Table)e.Value).ToList();
        var replacements=new Dictionary<long,Table>();
        int deleted=0;
        foreach (var (id,prior) in original)
        {
            target.TryGetValue(id,out var next);
            if (Same(prior,next)) continue;
            if (!layout.zones.TryGetValue(id,out var zone))
            {
                if (next!=null) kept.Add(next.Text("name"));
                continue;
            }
            if (!Same(prior,zone) || next==null && (referenced.Contains(id) || layout.taskZones.Contains(id)))
            {
                kept.Add((next ?? prior).Text("name"));
                continue;
            }
            if (next==null) { rows.Remove(zone); deleted++; }
            else replacements.Add(id,next);
        }
        foreach (var (id,zone) in target)
        {
            if (original.ContainsKey(id)) continue;
            Check(!layout.zones.ContainsKey(id),"New zone ID already in use.");
            replacements.Add(id,zone);
            rows.Add(zone);
        }
        if (deleted==0 && replacements.Count==0) return 0;
        var merged=new Table();
        var literals=new List<string>();
        foreach (var row in rows)
        {
            bool replaced=replacements.TryGetValue(row.Id("zoneId"),out var newer);
            var zone=newer ?? row;
            merged.Add((long)merged.Count+1,zone);
            literals.Add((replaced ? text : raw)[zone.Start..zone.End]);
        }
        edits.Add(new(table.Start,table.End,ArrayLiteral(literals)));
        local.Table("triggers")["zones"]=merged;
        return deleted+replacements.Count;
    }
}
