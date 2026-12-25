import com.google.gson.*;
import java.nio.file.*;
import java.util.*;
import java.util.regex.*;

/** Runs the actual stage-deletion functions against an in-memory draft.
 * Rendering is stubbed; NBT paths used here are represented as JSON trees. */
public class CheckStageDelete {
    static JsonElement copy(JsonElement value) { return new JsonParser().parse(value.toString()); }
    static Path functions;
    static Map<String,JsonObject> storage;
    static Map<String,Integer> scores;
    static JsonObject undo;
    static int historyCalls;
    static final Pattern PATH = Pattern.compile("([a-z_]+)|\\[(-?\\d+|\\{type:5\\})?\\]");
    record Ref(JsonElement parent, String key, Integer index) {
        JsonElement get() { return index==null ? parent.getAsJsonObject().get(key) : parent.getAsJsonArray().get(index); }
        void set(JsonElement value) { if(index==null) parent.getAsJsonObject().add(key,copy(value)); else parent.getAsJsonArray().set(index,copy(value)); }
        void remove() { if(index==null) parent.getAsJsonObject().remove(key); else parent.getAsJsonArray().remove(index); }
    }
    static List<Ref> refs(String owner,String path) {
        List<JsonElement> parents=new ArrayList<>(List.of(storage.computeIfAbsent(owner,k->new JsonObject())));
        List<Ref> result=new ArrayList<>(); Matcher matcher=PATH.matcher(path); int end=0;
        while(matcher.find()) {
            if(matcher.start()!=end && !path.substring(end,matcher.start()).equals(".")) throw new AssertionError(path);
            end=matcher.end(); result=new ArrayList<>();
            for(JsonElement parent:parents) {
                if(matcher.group(1)!=null) {
                    if(parent.isJsonObject()) result.add(new Ref(parent,matcher.group(1),null));
                } else if(parent.isJsonArray()) {
                    JsonArray list=parent.getAsJsonArray(); String index=matcher.group(2);
                    if(index==null || index.startsWith("{")) {
                        for(int i=0;i<list.size();i++) if(index==null || list.get(i).getAsJsonObject().get("type").getAsInt()==5) result.add(new Ref(parent,null,i));
                    } else {
                        int i=Integer.parseInt(index); if(i<0) i+=list.size();
                        if(i>=0 && i<list.size()) result.add(new Ref(parent,null,i));
                    }
                }
            }
            parents=new ArrayList<>(); for(Ref ref:result) if(ref.get()!=null) parents.add(ref.get());
        }
        if(end!=path.length()) throw new AssertionError(path);
        return result;
    }
    static JsonElement get(String owner,String path) {
        var matches=refs(owner,path); return matches.isEmpty()?null:matches.getFirst().get();
    }
    static boolean exists(String owner,String path) { return get(owner,path)!=null; }
    static int score(String key) { return scores.getOrDefault(key,0); }
    static int number(JsonElement value) { if(value==null) return 0; return value.isJsonArray()?value.getAsJsonArray().size():value.getAsInt(); }
    static int run(String line) throws Exception {
        if(line.isBlank() || line.startsWith("#")) return 0;
        String[] t=line.split(" ");
        if(t[0].equals("execute")) {
            int split=line.indexOf(" run "); String command=line.substring(split+5);
            int storeKind=0; String holder=null,owner=null,path=null; int i=1;
            while(i<t.length && !t[i].equals("run")) {
                if(t[i].equals("store")) {
                    if(!t[i+1].equals("result")) throw new AssertionError(line);
                    if(t[i+2].equals("score")) { storeKind=1; holder=t[i+3]; i+=5; }
                    else { storeKind=2; owner=t[i+3]; path=t[i+4]; i+=7; }
                    continue;
                }
                boolean invert=t[i].equals("unless"), ok;
                if(!invert && !t[i].equals("if")) throw new AssertionError(line);
                if(t[i+1].equals("data")) { ok=exists(t[i+3],t[i+4]); i+=5; }
                else if(t[i+1].equals("score")) {
                    int left=score(t[i+2]); String op=t[i+4];
                    if(op.equals("matches")) { ok=range(left,t[i+5]); i+=6; }
                    else { int right=score(t[i+5]); ok=switch(op) {case "="->left==right;case ">"->left>right;case "<"->left<right;case "<="->left<=right; default->throw new AssertionError(line);}; i+=7; }
                } else throw new AssertionError(line);
                if(ok==invert) return 0;
            }
            int result=run(command);
            if(storeKind==1) scores.put(holder,result);
            if(storeKind==2) for(Ref ref:refs(owner,path)) ref.set(new JsonPrimitive(result));
            return result;
        }
        if(t[0].equals("function")) { invoke(t[1].substring(4)); return 1; }
        if(line.startsWith("tellraw ")) return 1;
        if(line.startsWith("scoreboard players ")) {
            String holder=t[3];
            if(t[2].equals("get")) return score(holder);
            if(t[2].equals("set")) { scores.put(holder,Integer.parseInt(t[5])); return 1; }
            if(t[2].equals("remove")) { scores.put(holder,score(holder)-Integer.parseInt(t[5])); return 1; }
            if(t[2].equals("operation") && t[5].equals("=")) { scores.put(holder,score(t[6])); return 1; }
            throw new AssertionError(line);
        }
        if(line.startsWith("data get storage ")) return number(get(t[3],t[4]));
        if(line.startsWith("data remove storage ")) {
            var matches=refs(t[3],t[4]); Collections.reverse(matches);
            for(Ref ref:matches) ref.remove(); return matches.size();
        }
        if(line.startsWith("data modify storage ")) {
            JsonElement value;
            if(t[6].equals("from")) value=get(t[8],t[9]);
            else if(t[6].equals("value")) {
                String raw=line.substring(line.indexOf(" value ")+7).replaceAll("([a-z_]+):","\"$1\":").replaceAll("(-?\\d+)b\\b","$1");
                value=new JsonParser().parse(raw);
            } else throw new AssertionError(line);
            if(value==null) return 0;
            for(Ref ref:refs(t[3],t[4])) {
                if(t[5].equals("append")) ref.get().getAsJsonArray().add(copy(value));
                else if(t[5].equals("set")) ref.set(value);
                else throw new AssertionError(line);
            }
            return 1;
        }
        throw new AssertionError(line);
    }
    static boolean range(int value,String range) {
        if(!range.contains("..")) return value==Integer.parseInt(range);
        String[] bounds=range.split("\\.\\.",-1);
        return (bounds[0].isEmpty()||value>=Integer.parseInt(bounds[0])) && (bounds[1].isEmpty()||value<=Integer.parseInt(bounds[1]));
    }
    static void invoke(String name) throws Exception {
        if(name.equals("routes/creator/history/push")) { undo=copy(get("kbt:routes","draft")).getAsJsonObject(); historyCalls++; return; }
        if(name.equals("routes/creator/visuals/rebuild") || name.equals("routes/creator/menu/stages")) return;
        for(String line:Files.readAllLines(functions.resolve(name+".mcfunction"))) run(line);
    }
    static void require(boolean value,String message) { if(!value) throw new AssertionError(message); }
    public static void main(String[] args) throws Exception {
        functions=Path.of(args.length==0?"data/kbt/functions":args[0]); int cases=0;
        for(String mode:List.of("route","movement")) for(int count=1;count<=12;count++) for(int selected=1;selected<=count;selected++) {
            JsonObject draft=new JsonParser().parse("{\"id\":42,\"source\":1,\"mode\":\""+mode+"\",\"ready\":1,\"stage\":"+selected+",\"checkpoint_chain\":1,\"checkpoint_regenerate\":1,\"stages\":[],\"start\":{\"stage\":1,\"pos\":[1,2,3]},\"finish\":{\"stage\":"+count+",\"pos\":[4,5,6]}}").getAsJsonObject();
            JsonArray stages=draft.getAsJsonArray("stages");
            for(int stage=1;stage<=count;stage++) {
                JsonObject item=new JsonObject(); item.addProperty("index",stage); item.addProperty("label","original "+stage);
                JsonArray elements=new JsonArray(); item.add("elements",elements);
                for(int type:new int[]{2,3,8,12,13,15,17,21,23,5,5}) {
                    if(stage==count && type==5) continue;
                    JsonObject element=new JsonParser().parse("{\"type\":"+type+",\"stage\":"+stage+",\"pos\":[1,2,3],\"payload\":{\"keep\":\"unchanged\"}}").getAsJsonObject();
                    if(type==5 && stage%2==0) element.addProperty("regenerate",1);
                    elements.add(element);
                }
                stages.add(item);
            }
            JsonObject original=copy(draft).getAsJsonObject(); storage=new HashMap<>(); scores=new HashMap<>(); historyCalls=0;
            storage.put("kbt:routes",new JsonObject()); storage.get("kbt:routes").add("draft",draft);
            scores.put("#rc_stage",selected); scores.put("#rc_count",count); scores.put("#rc_show_all",1);
            invoke("routes/creator/stages/delete_begin");
            JsonArray actual=draft.getAsJsonArray("stages"); int expectedCount=Math.max(1,count-1);
            require(actual.size()==expectedCount,"Stage count");
            require(draft.get("stage").getAsInt()==Math.min(selected,expectedCount),"Selected stage");
            require(historyCalls==1 && undo.equals(original),"Undo must preserve the complete original draft");
            require(!draft.has("checkpoint_chain") && !draft.has("checkpoint_regenerate") && draft.get("ready").getAsInt()==0,"Editor flags");
            require(!exists("kbt:route_runtime","stage_delete"),"Scratch storage cleanup");
            require(score("#rc_show_all")==1,"Preview mode");
            int next=0;
            for(int old=1;old<=count;old++) if(old!=selected) {
                JsonObject expected=copy(original.getAsJsonArray("stages").get(old-1)).getAsJsonObject(); expected.addProperty("index",++next);
                JsonArray elements=expected.getAsJsonArray("elements");
                for(int i=elements.size()-1;i>=0;i--) {
                    JsonObject element=elements.get(i).getAsJsonObject(); element.addProperty("stage",next);
                    if(selected==count && next==expectedCount && element.get("type").getAsInt()==5) elements.remove(i);
                }
                require(expected.equals(actual.get(next-1)),"Kept stage changed unexpectedly: "+count+"/"+selected+"/"+old);
            }
            if(count==1) require(actual.get(0).getAsJsonObject().getAsJsonArray("elements").size()==0,"Single stage must become empty");
            require(draft.has("start")== (selected!=1),"Deleted Start");
            require(draft.has("finish")== (selected!=count),"Deleted Finish");
            if(draft.has("finish")) require(draft.getAsJsonObject("finish").get("stage").getAsInt()==expectedCount,"Finish reindex");
            // The history system restores this same complete snapshot.
            storage.get("kbt:routes").add("draft",copy(undo));
            require(get("kbt:routes","draft").equals(original),"Undo round trip");
            cases++;
        }
        System.out.println("PASS: "+cases+" actual deletion-function cases: Route/Movement, first/middle/last/only stage, multiple/phase checkpoints, task metadata, endpoints, selection, Undo and cleanup. Rendering requires an in-game check.");
    }
}
