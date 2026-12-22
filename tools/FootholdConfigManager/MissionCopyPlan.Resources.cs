using System.Text.RegularExpressions;
using static FootholdConfigManager.MissionCopyCatalog;
using Table = FootholdConfigManager.MissionCopyTable;

namespace FootholdConfigManager;

internal sealed partial class MissionCopyPlan
{
    private HashSet<string> PlayerBindings(Table refs,InspectedMissionArchive archive,Dictionary<string,string> hashes)
    {
        var extra = new HashSet<string>(StringComparer.Ordinal);
        Require(refs.All(p=>p.Key is string && p.Value is string),"Invalid resource table.");
        if (rule.Layout is {} layout)
            Require(!layout.Keys.Values.Any(k=>refs.ContainsKey(k)),"Incoming script key already used locally.");
        foreach (var (key,name) in _refs)
            if (!key.StartsWith("ResKey_ImageBriefing_",StringComparison.Ordinal) || !Image(name))
                Require(refs.Text(key)==name,"Changed mission resource.");
        foreach (var (key,name) in rule.Scripts)
            Require(refs.Values.Count(v=>string.Equals((string)v,name,StringComparison.OrdinalIgnoreCase))==1,
                "Changed or ambiguous script binding.");
        foreach (string key in refs.Keys)
        {
            var name=refs.Text(key);
            if (_refs.GetValueOrDefault(key)==name) continue;
            Require(name.Length>0 && !Regex.IsMatch(name,@"[/\\:\x00-\x1f]") &&
                archive.Members.Any(m=>m.Name==Root+name),"Missing or ambiguous custom resource.");
            if (Regex.IsMatch(key,@"\AResKey_ImageBriefing_[0-9]+\z") && Image(name)) continue;
            Require(!_refs.ContainsKey(key) && Regex.IsMatch(key,@"\AResKey_Action_[0-9]+\z") &&
                name.EndsWith(".lua",StringComparison.OrdinalIgnoreCase) && !_hashes.ContainsKey(Root+name) &&
                !name.Equals(Moose,StringComparison.OrdinalIgnoreCase) && refs.Values.Count(v=>Equals(v,name))==1 &&
                hashes.Remove(Root+name),"Conflicting custom script.");
            extra.Add(key);
        }
        return extra;
    }

    private byte[]? MergeBindings(InspectedMissionArchive archive,Table refs,CancellationToken token)
    {
        var keys=rule.Layout?.Keys ?? [];
        if (keys.Count==0 && Previous==null) return null;
        var raw=Table.Utf8.GetString(archive.Captures[MapFile]);
        foreach (var (from,to) in keys)
            raw=raw.Replace("[\""+from+"\"]","[\""+to+"\"]",StringComparison.Ordinal);
        if (Previous is {} old) raw=raw.Replace(old,Moose,StringComparison.Ordinal);
        var mapped=Table.Parse(raw,"mapResource",token);
        Require(mapped.Count==refs.Count,"Unexpected resource changes.");
        foreach (string key in refs.Keys)
            Require(mapped.Text(keys.GetValueOrDefault(key,key))==(key==rule.MooseKey ? Moose : refs.Text(key)),
                "Script binding mismatch.");
        return Table.Utf8.GetBytes(raw);
    }

    private static Table Shallow(Table input)
    {
        var result=new Table();
        foreach (var (k,v) in input) result.Add(k,v);
        return result;
    }

    private Table BaseDocument(Table doc,HashSet<string> extra)
    {
        if (extra.Count==0) return doc;
        var rules=doc.Table("trigrules");
        var added=rules.Keys.OfType<long>().Where(i=>i>_lastRule).Order().ToArray();
        if (added.Length==0) return doc;
        var result=Shallow(doc);
        var trig=Shallow(doc.Table("trig"));
        result["trig"]=trig;
        result["trigrules"]=rules=Shallow(rules);
        foreach (var key in new[]{"actions","flag","conditions","funcStartup"})
            trig[key]=Shallow(trig.Table(key));
        long last=_lastRule;
        foreach (var i in added)
        {
            var r=rules.Table(i);
            Require(i==++last && r.Keys.All(k=>k is "predicate" or "comment" or "rules" or "eventlist" or "actions" or "colorItem")
                && r.Text("predicate")=="triggerStart" && r.Table("rules").Count==0 && r.Text("eventlist")==""
                && r.Table("actions").Count==1,"Unsupported custom trigger.");
            var action=r.Table("actions").Table(1L);
            var key=action.Text("file");
            Require(extra.Contains(key) && action.Count==2 && action.Text("predicate")=="a_do_script_file"
                && trig.Table("actions").Text(i)==$"a_do_script_file(getValueResourceByKey(\\\"{key}\\\"));"
                && trig.Table("flag").GetValueOrDefault(i) is true && trig.Table("conditions").Text(i)=="return(true)"
                && trig.Table("funcStartup").Text(i)==$"if mission.trig.conditions[{i}]() then mission.trig.actions[{i}]() end",
                "Custom script and trigger disagree.");
            foreach (var keyName in new[]{"actions","flag","conditions","funcStartup"})
                trig.Table(keyName).Remove(i);
            rules.Remove(i);
        }
        return result;
    }

    private long TriggerEdits(Table doc,InspectedMissionArchive archive,List<Edit> edits)
    {
        if (rule.Layout?.Keys is not {Count:>0} keys) return 0;
        string text=Table.Utf8.GetString(archive.Captures["mission"]);
        // Restrict editor changes to the author's actions. Player notes can mention old keys.
        var rules=doc.Table("trigrules");
        var sections=rules.Keys.OfType<long>().Where(i=>i<=_lastRule)
            .Select(i=>rules.Table(i).Table("actions")).Prepend(doc.Table("trig").Table("actions"));
        foreach (var part in sections)
        {
            var block=Regex.Replace(text[part.Start..part.End],@"\bResKey_Action_[0-9]+\b",
                m=>keys.GetValueOrDefault(m.Value,m.Value));
            edits.Add(new(part.Start,part.End,block));
        }
        var highest=keys.Values.Max(v=>long.Parse(v.Split('_').Last()));
        if (doc.Id("maxDictId")<highest)
        {
            var matches=Regex.Matches(text,"\\[\"maxDictId\"\\]\\s*=\\s*([0-9]+)");
            Require(matches.Count==1,"Ambiguous resource counter.");
            var num=matches[0].Groups[1];
            edits.Add(new(num.Index,num.Index+num.Length,highest.ToString()));
        }
        return highest;
    }
}
