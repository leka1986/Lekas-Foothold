using System.Text.RegularExpressions;
using static FootholdConfigManager.MissionCopyCatalog;
using Table = FootholdConfigManager.MissionCopyTable;

namespace FootholdConfigManager;

internal sealed partial class MissionCopyPlan
{
    private static bool Sound(string path) => path.StartsWith(Root,StringComparison.Ordinal)
        && Regex.IsMatch(path[Root.Length..],@"\A[^/\\:\x00-\x1f]+\.(?:ogg|wav)\z",RegexOptions.IgnoreCase|RegexOptions.CultureInvariant);

    private HashSet<string> PlayerBindings(Table refs,InspectedMissionArchive archive,
        out Dictionary<string,string> slots)
    {
        var extra = new HashSet<string>(StringComparer.Ordinal);
        Require(refs.All(p=>p.Key is string && p.Value is string),"Invalid resource table.");
        slots = new(StringComparer.Ordinal);
        var scripts = rule.Scripts.ToDictionary(p=>p.Value,p=>p.Key,StringComparer.OrdinalIgnoreCase);
        foreach (string local in refs.Keys)
            if (scripts.TryGetValue(refs.Text(local),out var author))
                Require(rule.Scripts[author]==refs.Text(local) && Regex.IsMatch(local,@"\AResKey_Action_[0-9]+\z")
                    && slots.TryAdd(author,local),"Changed or ambiguous script binding.");
        Require(slots.Count==scripts.Count,"Missing mission script.");
        var bound = slots.Values.ToHashSet(StringComparer.Ordinal);
        foreach (var (key,name) in _refs)
            if (!slots.ContainsKey(key) && (!key.StartsWith("ResKey_ImageBriefing_",StringComparison.Ordinal) || !Image(name)))
                Require(refs.Text(key)==name,"Changed mission resource.");
        foreach (string key in refs.Keys)
        {
            var name=refs.Text(key);
            if (bound.Contains(key) || _refs.GetValueOrDefault(key)==name) continue;
            Require(name.Length>0 && !Regex.IsMatch(name,@"[/\\:\x00-\x1f]") &&
                archive.Members.Any(m=>m.Name==Root+name),"Missing or ambiguous custom resource.");
            if (name.EndsWith(".lua",StringComparison.OrdinalIgnoreCase) && Regex.IsMatch(key,@"\AResKey_Action_[0-9]+(?:__reference)?\z"))
                extra.Add(key);
        }
        return extra;
    }

    private byte[]? MergeBindings(InspectedMissionArchive archive,Table refs,Dictionary<string,string> slots,
        Table doc,CancellationToken token,out Dictionary<string,string> added)
    {
        added=new(StringComparer.Ordinal);
        if (!_links.Changed && !_legacyAlias) return null;
        var raw=Table.Utf8.GetString(archive.Captures[MapFile]);
        var parsed=Table.Parse(raw,"mapResource",token,captureRootFields:true);
        var fields=parsed.Fields!;
        var expected=Shallow(refs);
        var edits=new List<Edit>();
        if (_legacyAlias && !refs.ContainsKey("ResKey_Action_62") && fields.TryGetValue("ResKey_Action_62",out var alias))
            edits.Add(new(alias.Start,alias.End,""));
        foreach (var (author,filename) in _links.Renames)
        {
            var key=slots[author];
            var slot=fields[key];
            edits.Add(new(slot.Left,slot.Right,"\""+filename+"\""));
            expected[key]=filename;
        }
        if (_links.Added.Count!=0)
        {
            long last=doc.Id("maxDictId");
            foreach (string key in parsed.Keys)
                if (Regex.Match(key,@"_(\d+)(?:__reference)?\z") is { Success:true } m)
                    last=Math.Max(last,long.Parse(m.Groups[1].Value));
            foreach (var (target,name) in _links.Added)
            {
                Require(last>=0 && last<int.MaxValue,"Invalid mission resource counter.");
                var key="ResKey_Action_"+(++last);
                added.Add(target,key);
                expected.Add(key,name);
                edits.Add(new(parsed.Start+1,parsed.Start+1,$"\n[\"{key}\"] = \"{name}\","));
            }
        }
        if (edits.Count==0) return null;
        var result=MissionCopyEdits.Splice(raw,edits.OrderBy(e=>e.Start));
        Require(MissionLayout.Same(Table.Parse(result,"mapResource",token),expected),"Script binding mismatch.");
        return Table.Utf8.GetBytes(result);
    }

    private MissionCopyEdits WithScripts(MissionCopyEdits patch,InspectedMissionArchive archive,
        Dictionary<string,string> slots,Dictionary<string,string> added,CancellationToken token)
    {
        if (added.Count==0) return patch;
        var input=archive.Captures["mission"];
        var text=Table.Utf8.GetString(patch.Apply(input));
        var doc=Table.Parse(text,"mission",token);
        var trig=doc.Table("trig");
        var rules=doc.Table("trigrules");
        var local=slots.ToDictionary(p=>rule.Layout!.Keys.GetValueOrDefault(p.Key,p.Key),p=>p.Value);
        foreach (var p in added) local.Add(p.Key,p.Value);
        var edits=new List<Edit>();
        void Insert(Table t,long index,string literal,object value)
        {
            Require(t.TryAdd(index,value),"New release trigger conflicts with a player trigger.");
            edits.Add(new(t.Start+1,t.Start+1,$"\n[{index}] = {literal},"));
        }
        void StringField(string field,long index,string value) =>
            Insert(trig.Table(field),index,"\""+value+"\"",value);
        foreach (var change in _links.Rules)
        {
            var i=change.Index;
            var keys=change.Keys.Select(key=>local[key]).ToArray();
            var calls=string.Concat(keys.Select(MissionScriptLinks.Call));
            if (change.Appended is {} row)
            {
                var literal=Regex.Replace(row,@"(\[""file""\]\s*=\s*"")(ResKey_Action_[0-9]+)""",
                    m=>m.Groups[1].Value+local[m.Groups[2].Value]+"\"");
                var obj=Table.Parse("rule="+literal,"rule",token);
                Require(obj.Table("actions").Tables.Select(a=>a.Text("file")).SequenceEqual(keys),"New script actions disagree.");
                Insert(rules,i,literal,obj);
                var once=obj.Text("predicate")=="triggerOnce";
                StringField("actions",i,calls+(once ? $" mission.trig.func[{i}]=nil;" : ""));
                Insert(trig.Table("flag"),i,"true",true);
                StringField("conditions",i,once ? $"return(c_time_after({obj.Table("rules").Table(1L).Id("seconds")}) )" : "return(true)");
                StringField(once ? "func" : "funcStartup",i,$"if mission.trig.conditions[{i}]() then mission.trig.actions[{i}]() end");
                continue;
            }
            var actions=rules.Table(i).Table("actions");
            var old=string.Concat(actions.Keys.Cast<long>().Order().Select(k=>MissionScriptLinks.Call(actions.Table(k).Text("file"))));
            var compiled=trig.Table("actions");
            Require(compiled.Text(i).StartsWith(old,StringComparison.Ordinal),"Original script trigger changed.");
            var offset=text.IndexOf(old,compiled.Start,compiled.End-compiled.Start,StringComparison.Ordinal);
            Require(offset>=0 && offset==text.LastIndexOf(old,compiled.End-1,compiled.End-compiled.Start,StringComparison.Ordinal),
                "Ambiguous script trigger.");
            edits.Add(new(offset,offset+old.Length,calls));
            compiled[i]=calls+compiled.Text(i)[old.Length..];
            var body="{"+string.Concat(keys.Select((k,n)=>$"\n[{n+1}]={{[\"predicate\"]=\"a_do_script_file\",[\"file\"]=\"{k}\"}},"))+"\n}";
            edits.Add(new(actions.Start,actions.End,body));
            rules.Table(i)["actions"]=Table.Parse("actions="+body,"actions",token);
        }
        var highest=added.Values.Max(k=>long.Parse(k.Split('_').Last()));
        var counter=Regex.Matches(text,"\\[\"maxDictId\"\\]\\s*=\\s*([0-9]+)");
        Require(counter.Count==1,"Ambiguous resource counter.");
        var number=counter[0].Groups[1];
        edits.Add(new(number.Index,number.Index+number.Length,highest.ToString()));
        doc["maxDictId"]=highest;
        var final=patch with {ScriptEdits=edits.OrderBy(e=>e.Start).ToArray()};
        var result=final.Apply(input);
        Require(Table.Parse(Table.Utf8.GetString(result),"mission",token).Fingerprint()==doc.Fingerprint(),
            "Unexpected mission data after script insertion.");
        return final with {ResultHash=FilePatchEnvelope.Digest(result)};
    }

    private static Table Shallow(Table input)
    {
        var result=new Table();
        foreach (var (k,v) in input) result.Add(k,v);
        return result;
    }

    private Table BaseDocument(Table doc,HashSet<string> extra,Dictionary<string,long>? delayed=null)
    {
        if (extra.Count==0) return doc;
        var rules=doc.Table("trigrules");
        var added=rules.Keys.OfType<long>().Where(i=>i>_lastRule).Order().ToArray();
        if (added.Length==0)
        {
            Require(delayed is null || !extra.Any(k=>k.EndsWith("__reference",StringComparison.Ordinal)), "Unbound custom script.");
            return doc;
        }
        var result=Shallow(doc);
        var trig=Shallow(doc.Table("trig"));
        result["trig"]=trig;
        result["trigrules"]=rules=Shallow(rules);
        foreach (var key in new[]{"actions","flag","conditions","funcStartup","func"})
            if (trig.ContainsKey(key)) trig[key]=Shallow(trig.Table(key));
        long last=_lastRule;
        var triggers=new HashSet<string>(StringComparer.Ordinal);
        foreach (var i in added)
        {
            var r=rules.Table(i);
            Require(i==++last && r.Keys.All(k=>k is "predicate" or "comment" or "rules" or "eventlist" or "actions" or "colorItem")
                && r.Text("eventlist")==""
                && r.Table("actions").Count==1,"Unsupported custom trigger.");
            var action=r.Table("actions").Table(1L);
            var key=action.Text("file");
            var schedule=r.Table("rules");
            var condition="return(true)";
            var field="funcStartup";
            var command=$"a_do_script_file(getValueResourceByKey(\\\"{key}\\\"));";
            Require(delayed is null || triggers.Add(key),"Duplicate custom script trigger.");
            if (delayed is not null && r.Text("predicate")=="triggerOnce")
            {
                var timer=schedule.Table(1L);
                var seconds=timer.Id("seconds");
                Require(schedule.Count==1 && timer.Count==2 && timer.Text("predicate")=="c_time_after"
                    && seconds>0,"Unsupported delayed script trigger.");
                delayed.Add(key,seconds);
                field="func";
                condition=$"return(c_time_after({seconds}) )";
                command+=$" mission.trig.func[{i}]=nil;";
            }
            else Require(r.Text("predicate")=="triggerStart" && schedule.Count==0,"Unsupported custom trigger.");
            Require(extra.Contains(key) && action.Count==2 && action.Text("predicate")=="a_do_script_file"
                && trig.Table("actions").Text(i)==command
                && trig.Table("flag").GetValueOrDefault(i) is true && trig.Table("conditions").Text(i)==condition
                && trig.Table(field).Text(i)==$"if mission.trig.conditions[{i}]() then mission.trig.actions[{i}]() end",
                "Custom script and trigger disagree.");
            foreach (var keyName in new[]{"actions","flag","conditions",field})
                trig.Table(keyName).Remove(i);
            rules.Remove(i);
        }
        Require(delayed is null || extra.All(k=>!k.EndsWith("__reference",StringComparison.Ordinal) || delayed.ContainsKey(k)),
            "Unbound custom script.");
        return result;
    }

    // Normalize only the two DCS script action representations for comparison.
    // The local trigger bytes and all non-script references stay untouched.
    private static Table NormalizeScripts(Table doc,Dictionary<string,string> slots)
    {
        if (slots.All(p=>p.Key==p.Value)) return doc;
        var reverse=slots.ToDictionary(p=>p.Value,p=>p.Key,StringComparer.Ordinal);
        string Resolve(string key) => reverse.GetValueOrDefault(key) ?? throw new InvalidDataException("Unknown script reference.");
        var seen=new HashSet<string>();
        var result=Shallow(doc);
        var trig=Shallow(doc.Table("trig"));
        var compiled=Shallow(trig.Table("actions"));
        var rules=Shallow(doc.Table("trigrules"));
        result["trig"]=trig;
        trig["actions"]=compiled;
        result["trigrules"]=rules;
        foreach (var i in rules.Keys.ToArray())
        {
            var row=Shallow(rules.Table(i));
            var actions=Shallow(row.Table("actions"));
            row["actions"]=actions;
            rules[i]=row;
            foreach (var j in actions.Keys.ToArray())
            {
                var action=actions.Table(j);
                if (action.Text("predicate")!="a_do_script_file") continue;
                var key=Resolve(action.Text("file"));
                var copy=Shallow(action);
                copy["file"]=key;
                actions[j]=copy;
                seen.Add(key);
            }
            if (compiled.ContainsKey(i))
                compiled[i]=Regex.Replace(compiled.Text(i),"""a_do_script_file\(getValueResourceByKey\(\\"(ResKey_Action_[0-9]+)\\"\)\);""",
                    m=>m.Value.Replace(m.Groups[1].Value,Resolve(m.Groups[1].Value),StringComparison.Ordinal));
        }
        Require(slots.All(p=>p.Key==p.Value || seen.Contains(p.Key)),"Unbound mission script.");
        return result;
    }
}
