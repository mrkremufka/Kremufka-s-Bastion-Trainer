import java.nio.file.*;
import java.lang.reflect.*;
import java.io.*;
import java.util.*;
import java.util.regex.*;

/** Validates generated values with Minecraft 1.16.1's own StringNbtReader. */
public class CheckBatchSnbt {
    static Class<?> compound, tag;
    static Method get,put,keys,parse;
    static Object findPayload(Object value) throws Exception {
        if(compound.isInstance(value)) {
            Object found=get.invoke(value,"kbt_share"); if(found!=null) return found;
            for(Object key:(Set<?>)keys.invoke(value)) { found=findPayload(get.invoke(value,key)); if(found!=null) return found; }
        } else if(value instanceof List<?> list) for(Object child:list) { Object found=findPayload(child); if(found!=null) return found; }
        return null;
    }
    static List<Object> path(String text) throws Exception {
        var result=new ArrayList<Object>();
        Matcher m=Pattern.compile("(?:^|\\.)(\\\"(?:\\\\.|[^\\\"])*\\\"|[A-Za-z0-9_]+)|\\[(-?\\d+)\\]").matcher(text);
        int end=0;
        while(m.find()) {
            if(m.start()!=end) throw new AssertionError("Unparsed NBT path: "+text);
            if(m.group(2)!=null) result.add(Integer.valueOf(m.group(2)));
            else if(m.group(1).startsWith("\"")) result.add(compound.getMethod("l",String.class).invoke(parse.invoke(null,"{v:"+m.group(1)+"}"),"v"));
            else result.add(m.group(1));
            end=m.end();
        }
        if(end!=text.length()) throw new AssertionError("Invalid NBT path: "+text);
        return result;
    }
    @SuppressWarnings("unchecked") static void apply(Object storage,String pathText,Object value,boolean append) throws Exception {
        var parts=path(pathText); Object parent=storage;
        for(int i=0;i<parts.size()-(append?0:1);i++) {
            Object part=parts.get(i);
            if(part instanceof Integer index) { var list=(List<Object>)parent; parent=list.get(index<0?list.size()+index:index); }
            else parent=get.invoke(parent,part);
            if(parent==null) throw new AssertionError("Missing parent in "+pathText);
        }
        if(append) ((List<Object>)parent).add(value);
        else {
            Object last=parts.get(parts.size()-1);
            if(last instanceof Integer index) { var list=(List<Object>)parent; list.set(index<0?list.size()+index:index,value); }
            else put.invoke(parent,last,value);
        }
    }
    public static void main(String[] args) throws Exception {
        parse=Class.forName("lv").getMethod("a",String.class);
        compound=Class.forName("le"); tag=Class.forName("lu");
        get=compound.getMethod("c",String.class); put=compound.getMethod("a",String.class,tag); keys=compound.getMethod("d");
        int commands=0,roundTrips=0;
        try(var files=Files.list(Path.of(args[0]))) {
            for(var file:files.filter(p->p.getFileName().toString().matches("route_\\d+\\.mcfunction")).toList()) {
                Object storage=compound.getConstructor().newInstance();
                boolean direct=false;
                for(String line:Files.readAllLines(file)) {
                    int at=line.indexOf(" set value "), size=11;
                    if(at<0) { at=line.indexOf(" append value "); size=14; }
                    if(at<0 || !line.startsWith("data modify storage kbt:share payload")) continue;
                    try {
                        Object wrapped=parse.invoke(null,"{value:"+line.substring(at+size)+"}");
                        String pathText=line.substring("data modify storage kbt:share ".length(),at);
                        apply(storage,pathText,get.invoke(wrapped,"value"),size==14); direct=true;
                    }
                    catch(InvocationTargetException e) { throw new Exception("Invalid Minecraft SNBT in "+file+": "+line,e.getCause()); }
                    commands++;
                }
                if(direct && args.length>1) {
                    var source=Path.of(args[1]).resolve(file.getFileName().toString().replace(".mcfunction",".nbt"));
                    Object original;
                    try(var input=Files.newInputStream(source)) { original=Class.forName("lo").getMethod("a",InputStream.class).invoke(null,input); }
                    if(!Objects.equals(findPayload(original),get.invoke(storage,"payload"))) throw new AssertionError("Payload changed: "+file);
                    roundTrips++;
                }
            }
        }
        if(commands<23) throw new AssertionError("No generated payloads validated");
        System.out.println("PASS: Minecraft 1.16.1 parsed "+commands+" generated SNBT values.");
        if(args.length>1) System.out.println("PASS: "+roundTrips+" assembled payloads exactly equal the original binary NBT, including all numeric types and metadata.");
    }
}
