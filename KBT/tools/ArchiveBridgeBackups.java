import java.io.*;
import java.nio.file.*;
import java.util.*;
import java.util.zip.*;

/** Offline, lossless NBT migration for the four explicitly selected Bridge routes. */
public class ArchiveBridgeBackups {
    record Tag(int type, Object value) {}
    record ListTag(int type, List<Tag> values) {}
    static Tag read(DataInputStream in, int type) throws IOException {
        return new Tag(type, switch(type) {
            case 1 -> in.readByte(); case 2 -> in.readShort(); case 3 -> in.readInt();
            case 4 -> in.readLong(); case 5 -> in.readFloat(); case 6 -> in.readDouble();
            case 7 -> { byte[] b = new byte[in.readInt()]; in.readFully(b); yield b; }
            case 8 -> in.readUTF();
            case 9 -> { int t = in.readUnsignedByte(), n = in.readInt(); var a = new ArrayList<Tag>(); for(int i=0;i<n;i++) a.add(read(in,t)); yield new ListTag(t,a); }
            case 10 -> { var m = new LinkedHashMap<String,Tag>(); int t; while((t=in.readUnsignedByte())!=0) m.put(in.readUTF(),read(in,t)); yield m; }
            case 11 -> { int[] a = new int[in.readInt()]; for(int i=0;i<a.length;i++) a[i]=in.readInt(); yield a; }
            case 12 -> { long[] a = new long[in.readInt()]; for(int i=0;i<a.length;i++) a[i]=in.readLong(); yield a; }
            default -> throw new IOException("Unknown NBT type " + type);
        });
    }
    @SuppressWarnings("unchecked") static Map<String,Tag> map(Tag t) { return (Map<String,Tag>)t.value; }
    static void write(DataOutputStream out, Tag t) throws IOException {
        switch(t.type) {
            case 1 -> out.writeByte((Byte)t.value); case 2 -> out.writeShort((Short)t.value); case 3 -> out.writeInt((Integer)t.value);
            case 4 -> out.writeLong((Long)t.value); case 5 -> out.writeFloat((Float)t.value); case 6 -> out.writeDouble((Double)t.value);
            case 7 -> { byte[] a=(byte[])t.value; out.writeInt(a.length); out.write(a); }
            case 8 -> out.writeUTF((String)t.value);
            case 9 -> { var a=(ListTag)t.value; out.writeByte(a.type); out.writeInt(a.values.size()); for(var x:a.values) write(out,x); }
            case 10 -> { for(var e:map(t).entrySet()) { out.writeByte(e.getValue().type); out.writeUTF(e.getKey()); write(out,e.getValue()); } out.writeByte(0); }
            case 11 -> { int[] a=(int[])t.value; out.writeInt(a.length); for(int x:a) out.writeInt(x); }
            case 12 -> { long[] a=(long[])t.value; out.writeInt(a.length); for(long x:a) out.writeLong(x); }
            default -> throw new IOException("Unknown NBT type");
        }
    }
    static String rootName;
    static Tag load(Path p) throws IOException {
        try(var in=new DataInputStream(new GZIPInputStream(Files.newInputStream(p)))) {
            int type=in.readUnsignedByte(); rootName=in.readUTF(); return read(in,type);
        }
    }
    static void save(Path p, Tag root) throws IOException {
        try(var out=new DataOutputStream(new GZIPOutputStream(Files.newOutputStream(p)))) {
            out.writeByte(root.type); out.writeUTF(rootName); write(out,root);
        }
    }
    static byte[] payload(Tag t) throws IOException {
        var buffer=new ByteArrayOutputStream();
        try(var out=new DataOutputStream(buffer)) { write(out,t); }
        return buffer.toByteArray();
    }
    public static void main(String[] args) throws Exception {
        if(args[0].equals("--verify-combined-backups")) {
            for(int i=1;i<args.length;i++) {
                var archive=load(Path.of(args[i]));
                for(var entry:map(archive).entrySet()) {
                    var positions=new HashSet<String>(); int backups=0;
                    for(var route:((ListTag)entry.getValue().value).values) {
                        int routeGold=0;
                        for(var stage:((ListTag)map(route).get("stages").value).values) for(var element:((ListTag)map(stage).get("elements").value).values) {
                            var e=map(element);
                            if(!Objects.equals(e.get("type").value,4) || e.get("initial_block")==null || !e.get("initial_block").value.equals("minecraft:gold_block")) continue;
                            var p=(ListTag)e.get("block_pos").value;
                            int x=(Integer)p.values.get(0).value,y=(Integer)p.values.get(1).value,z=(Integer)p.values.get(2).value;
                            if(x < -64 || x > 63 || y < 0 || y > 127 || z < -64 || z > 63) throw new IOException("Gold target outside arena");
                            positions.add(x+","+y+","+z); routeGold++;
                        }
                        if(routeGold==0) throw new IOException("Backup has no gold targets"); backups++;
                    }
                    System.out.println("Verified "+entry.getKey()+": "+backups+" backups, "+positions.size()+" unique gold blocks in one arena.");
                }
            } return;
        }
        if(args[0].equals("--summarize-backups")) {
            var archive=load(Path.of(args[1]));
            for(var entry:map(archive).entrySet()) for(var r:((ListTag)entry.getValue().value).values) {
                var m=map(r); var recipe=m.get("recipe");
                int gold=0;
                for(var stage:((ListTag)m.get("stages").value).values) for(var e:((ListTag)map(stage).get("elements").value).values) {
                    var block=map(e).get("initial_block"); if(block!=null && block.value.equals("minecraft:gold_block")) gold++;
                }
                System.out.println(entry.getKey()+" / "+m.get("name").value+" / gold tasks="+gold+" / recipe="+recipe);
            } return;
        }
        if(args[0].equals("--compile-showcase")) {
            var urls=new TreeSet<String>(); collectShowcases(load(Path.of(args[1])),urls);
            var output=new StringBuilder("# Canonical JSON for legacy plain-URL metadata. New links use showcase_json.\n");
            for(String url:urls) {
                var uri=new java.net.URI(url);
                if(!Set.of("https","http").contains(uri.getScheme()) || uri.getHost()==null) continue;
                String json="{\"text\":\" [Showcase]\",\"color\":\"aqua\",\"clickEvent\":{\"action\":\"open_url\",\"value\":"+quote(url)+"}}";
                output.append("execute if data storage kbt:route_showcase input{showcase:"+quote(url)+"} run data modify storage kbt:route_showcase row set value "+quote(json)+"\n");
            }
            Files.writeString(Path.of(args[2]),output.toString()); System.out.println("Compiled legacy showcase links: "+urls.size()); return;
        }
        if(args[0].equals("--prepare-route-batch")) { prepareRouteBatch(Path.of(args[1]),Path.of(args[2]),Path.of(args[3])); return; }
        if(args[0].equals("--inspect-files")) {
            try(var paths=Files.list(Path.of(args[1]))) { for(var p:paths.filter(p->p.toString().endsWith(".nbt")).sorted().toList()) {
                var root=load(p); System.out.println("FILE "+p.getFileName()+" SIZE "+map(root).get("size")+" KEYS "+map(root).keySet()); inspectPayload(root);
            }} return;
        }
        if(args[0].equals("--archive-housing") || args[0].equals("--archive-stables-treasure")) { archiveHousing(Path.of(args[1]),Path.of(args[2]),Path.of(args[3]),args[0].equals("--archive-stables-treasure")); return; }
        if(args[0].equals("--verify-snapshots")) { verifySnapshots(Path.of(args[1]),Path.of(args[2])); return; }
        if(args[0].equals("--inspect-archive")) {
            var archive=load(Path.of(args[1]));
            for(var r:((ListTag)map(archive).get("bridge").value).values) {
                var m=map(r); for(String key:List.of("id","name","layout","start","finish","stages")) System.out.println(key+": "+m.get(key));
            }
            return;
        }
        if(args[0].equals("--inspect-misc")) { inspectMisc(Path.of(args[1])); return; }
        var root=load(Path.of(args[0]));
        var original=load(Path.of(args[0]));
        try(var in=new DataInputStream(new GZIPInputStream(Files.newInputStream(Path.of(args[0]))))) {
            in.readUnsignedByte(); in.readUTF();
            if(!Arrays.equals(in.readAllBytes(),payload(root))) throw new IOException("NBT round-trip changed source data");
        }
        var contents=map(map(root).get("data")).get("contents");
        System.out.println("Storage keys: " + map(contents).keySet());
        var routes=map(map(contents).get("routes"));
        var records=(ListTag)routes.get("records").value;
        for(var r:records.values) System.out.println(map(r).get("id") + " " + map(r).get("name"));
        if(args.length<2) return;
        var ids=Set.of(22,24,25,26);
        var selected=records.values.stream().filter(r->ids.contains(map(r).get("id").value)).toList();
        if(selected.size()!=4 || selected.stream().map(r->map(r).get("id").value).distinct().count()!=4) throw new IOException("Expected exactly four unique backup IDs");
        for(var r:selected) if(!Objects.equals(map(r).get("source").value,1)) throw new IOException("Not a custom route");
        if(map(contents).containsKey("gold_backups")) throw new IOException("Archive already exists; refusing overwrite");
        var archive=new LinkedHashMap<String,Tag>();
        archive.put("bridge",new Tag(9,new ListTag(10,new ArrayList<>(selected))));
        map(contents).put("gold_backups",new Tag(10,archive));
        records.values.removeAll(selected);
        // Editor copies also reserve IDs and can restore removed routes into the catalogue.
        cleanEditor(routes,ids);
        var meta=map(routes.get("meta"));
        meta.put("revision",new Tag(3,(Integer)meta.get("revision").value+1));
        save(Path.of(args[1]),root);
        var exportRoot=new LinkedHashMap<String,Tag>();
        exportRoot.put("bridge",archive.get("bridge"));
        save(Path.of(args[2]),new Tag(10,exportRoot));
        var check=load(Path.of(args[1]));
        var checkContents=map(map(map(check).get("data")).get("contents"));
        var remaining=(ListTag)map(checkContents.get("routes")).get("records").value;
        if(remaining.values.stream().anyMatch(r->ids.contains(map(r).get("id").value))) throw new IOException("Verification failed");
        if(!remaining.values.stream().anyMatch(r->Objects.equals(map(r).get("id").value,23))) throw new IOException("ID 23 missing");
        if(((ListTag)map(checkContents.get("gold_backups")).get("bridge").value).values.size()!=4) throw new IOException("Archive incomplete");
        var oldContents=map(map(map(original).get("data")).get("contents"));
        for(var e:oldContents.entrySet()) if(!e.getKey().equals("routes") && !Arrays.equals(payload(e.getValue()),payload(checkContents.get(e.getKey())))) throw new IOException("Unrelated storage changed: "+e.getKey());
        var oldRecords=(ListTag)map(oldContents.get("routes")).get("records").value;
        var expected=oldRecords.values.stream().filter(r->!ids.contains(map(r).get("id").value)).toList();
        if(!Arrays.equals(payload(new Tag(9,new ListTag(10,expected))),payload(new Tag(9,remaining)))) throw new IOException("Unrelated routes changed");
        if(!Arrays.equals(payload(new Tag(9,new ListTag(10,new ArrayList<>(selected)))),payload(map(checkContents.get("gold_backups")).get("bridge")))) throw new IOException("Archived routes changed");
        System.out.println("Verified: four backups archived; custom ID 23 retained.");
    }
    static String quote(String s) {
        var result=new StringBuilder("\"");
        for(char c:s.toCharArray()) switch(c) {
            case '"' -> result.append("\\\""); case '\\' -> result.append("\\\\");
            case '\n' -> result.append("\\n"); case '\r' -> result.append("\\r"); case '\t' -> result.append("\\t");
            default -> { if(c<32) result.append(String.format("\\u%04x",(int)c)); else result.append(c); }
        }
        return result.append('"').toString();
    }
    static void collectShowcases(Tag t,Set<String> urls) {
        if(t.type==10) {
            var value=map(t).get("showcase"); if(value!=null && value.type==8) urls.add((String)value.value);
            for(var c:map(t).values()) collectShowcases(c,urls);
        } else if(t.type==9) for(var c:((ListTag)t.value).values) collectShowcases(c,urls);
    }
    static Tag findPayload(Tag t) {
        if(t.type==10) {
            if(map(t).containsKey("kbt_share")) return map(t).get("kbt_share");
            for(var c:map(t).values()) { var p=findPayload(c); if(p!=null) return p; }
        } else if(t.type==9) for(var c:((ListTag)t.value).values) { var p=findPayload(c); if(p!=null) return p; }
        return null;
    }
    static void prepareRouteBatch(Path source,Path worldData,Path project) throws Exception {
        var world=load(worldData); var contents=map(map(map(world).get("data")).get("contents"));
        var seen=new HashSet<String>();
        for(var r:((ListTag)map(contents.get("routes")).get("records").value).values) {
            var share=map(r).get("share"); if(share!=null && share.type==11) seen.add(Arrays.toString((int[])share.value));
        }
        var functionDir=project.resolve("data/kbt/functions/share/batch"); Files.createDirectories(functionDir);
        var structureDir=project.resolve("data/kbt/structures/batch_routes"); Files.createDirectories(structureDir);
        var dispatch=new StringBuilder(); var report=new StringBuilder("file\tname\tstatus\tfull_snapshot\n");
        int index=0,skipped=0;
        try(var files=Files.list(source)) { for(var file:files.filter(p->p.toString().endsWith(".nbt")).sorted().toList()) {
            var root=load(file); var payload=findPayload(root);
            if(payload==null || !map(payload).get("v").value.equals(1)) throw new IOException("Unsupported export: "+file);
            var record=map(map(payload).get("record"));
            var share=record.get("share"); if(share==null || share.type!=11 || ((int[])share.value).length!=4) throw new IOException("Missing share identity: "+file);
            String name=(String)record.get("name").value;
            boolean full=map(payload).containsKey("blocks") && ((Number)map(payload).get("blocks").value).intValue()==1;
            if(!full && !record.containsKey("recipe")) throw new IOException("Missing generation recipe: "+file);
            if(!seen.add(Arrays.toString((int[])share.value))) {
                report.append(file.getFileName()+"\t"+name+"\tskipped-existing-share\t"+full+"\n"); skipped++; continue;
            }
            String stem="route_"+index;
            Files.copy(file,structureDir.resolve(stem+".nbt"),StandardCopyOption.REPLACE_EXISTING);
            if(!Arrays.equals(Files.readAllBytes(file),Files.readAllBytes(structureDir.resolve(stem+".nbt")))) throw new IOException("Copy mismatch");
            String load="data modify block 1000 231 -1102 name set value \"kbt:batch_routes/"+stem+"\"\n";
            if(full) load+="function kbt:share/import/blocks/begin\n";
            else load+="setblock 1000 232 -1102 minecraft:redstone_block\n";
            Files.writeString(functionDir.resolve(stem+".mcfunction"),load);
            dispatch.append("execute if score #batch_cursor kbt.settings matches "+index+" run function kbt:share/batch/"+stem+"\n");
            report.append(file.getFileName()+"\t"+name+"\tqueued\t"+full+"\n"); index++;
        }}
        Files.writeString(functionDir.resolve("dispatch.mcfunction"),dispatch.toString());
        Files.writeString(functionDir.resolve("count.mcfunction"),"scoreboard players set #batch_count kbt.settings "+index+"\n");
        var reportDir=project.resolve("backups/route-batch"); Files.createDirectories(reportDir);
        Files.writeString(reportDir.resolve("manifest.tsv"),report.toString());
        System.out.println("Queued "+index+" files; skipped "+skipped+" existing share identities. Copies verified.");
    }
    static void inspectPayload(Tag t) {
        if(t.type==10) {
            var m=map(t);
            if(m.containsKey("kbt_share")) {
                var payload=map(m.get("kbt_share")); System.out.println("PAYLOAD "+payload.keySet());
                var record=map(payload.get("record"));
                for(String key:List.of("name","share","bastion","layout","recipe")) System.out.println(key+" "+record.get(key));
            }
            for(var child:m.values()) inspectPayload(child);
        } else if(t.type==9) for(var child:((ListTag)t.value).values) inspectPayload(child);
    }
    static void archiveHousing(Path input, Path output, Path exported, boolean finalBatch) throws Exception {
        var root=load(input); var original=load(input);
        var contents=map(map(map(root).get("data")).get("contents"));
        var originalContents=map(map(map(original).get("data")).get("contents"));
        var routes=map(contents.get("routes")); var records=(ListTag)routes.get("records").value;
        var ids=Set.of(22,23,24);
        var selected=records.values.stream().filter(r->ids.contains(map(r).get("id").value)).toList();
        if(selected.size()!=3 || selected.stream().map(r->map(r).get("id").value).distinct().count()!=3) throw new IOException("Expected exactly three backups");
        for(var r:selected) {
            var m=map(r);
            int expectedType=finalBatch?(m.get("id").value.equals(24)?3:1):2;
            String prefix=expectedType==3?"Stables backups - ":expectedType==1?"Treasure backups - ":"Housing backups - ";
            if(!Objects.equals(m.get("source").value,1) || !Objects.equals(m.get("bastion").value,expectedType) || !((String)m.get("name").value).startsWith(prefix)) throw new IOException("Unexpected route selected");
            if(!map(m.get("layout")).get("mode").value.equals("snapshot")) throw new IOException("Housing layout not prepared");
            System.out.println("Archiving "+m.get("id").value+": "+m.get("name").value);
        }
        var gold=map(contents.get("gold_backups"));
        var exportRoot=new LinkedHashMap<String,Tag>();
        for(String key:finalBatch?List.of("treasure","stables"):List.of("housing")) {
            if(gold.containsKey(key)) throw new IOException("Archive already exists: "+key);
            int type=key.equals("treasure")?1:key.equals("stables")?3:2;
            var group=selected.stream().filter(r->map(r).get("bastion").value.equals(type)).toList();
            var list=new Tag(9,new ListTag(10,new ArrayList<>(group)));
            gold.put(key,list); exportRoot.put(key,list);
        }
        // Freeze every archived snapshot plane. Future custom saves must use a fresh plane.
        double maxZ=200000;
        if(gold.containsKey("snapshot_write_z")) maxZ=Math.max(maxZ,((Number)gold.get("snapshot_write_z").value).doubleValue());
        for(var entry:gold.values()) if(entry.type==9 && ((ListTag)entry.value).type==10) {
            for(var route:((ListTag)entry.value).values) {
                var layout=map(route).get("layout");
                if(layout!=null && map(layout).containsKey("snapshot_z")) maxZ=Math.max(maxZ,((Number)map(layout).get("snapshot_z").value).doubleValue());
            }
        }
        gold.put("snapshot_write_z",new Tag(6,maxZ+512));
        records.values.removeAll(selected); cleanEditor(routes,ids);
        var meta=map(routes.get("meta")); meta.put("revision",new Tag(3,(Integer)meta.get("revision").value+1));
        save(output,root);
        save(exported,new Tag(10,exportRoot));
        var checked=load(output); var checkedContents=map(map(map(checked).get("data")).get("contents"));
        var checkedGold=map(checkedContents.get("gold_backups"));
        for(var e:originalContents.entrySet()) if(!Set.of("routes","gold_backups").contains(e.getKey()) && !Arrays.equals(payload(e.getValue()),payload(checkedContents.get(e.getKey())))) throw new IOException("Unrelated storage changed: "+e.getKey());
        for(var e:map(originalContents.get("gold_backups")).entrySet()) if(!e.getKey().equals("snapshot_write_z") && !Arrays.equals(payload(e.getValue()),payload(checkedGold.get(e.getKey())))) throw new IOException("Existing archive changed");
        var oldRecords=(ListTag)map(originalContents.get("routes")).get("records").value;
        var expected=oldRecords.values.stream().filter(r->!ids.contains(map(r).get("id").value)).toList();
        if(!Arrays.equals(payload(new Tag(9,new ListTag(10,expected))),payload(map(checkedContents.get("routes")).get("records")))) throw new IOException("Unexpected catalogue changes");
        for(var e:exportRoot.entrySet()) if(!Arrays.equals(payload(e.getValue()),payload(checkedGold.get(e.getKey())))) throw new IOException("Archive mismatch: "+e.getKey());
        System.out.println("Verified: three backups archived, existing archives preserved, new snapshot save Z="+(maxZ+512));
    }
    static void verifySnapshots(Path archivePath, Path regionDirectory) throws Exception {
        var archive=load(archivePath);
        int checked=0;
        for(var archiveList:map(archive).values()) for(var route:((ListTag)archiveList.value).values) {
            var m=map(route); int id=(Integer)m.get("id").value;
            var layout=map(m.get("layout"));
            if(!layout.get("mode").value.equals("snapshot")) throw new IOException("No snapshot: "+id);
            int bank=(Integer)layout.get("bank").value;
            int snapshotZ=layout.containsKey("snapshot_z")?((Number)layout.get("snapshot_z").value).intValue():200000;
            int startX=(200000+id*320+bank*160)/16, startZ=snapshotZ/16;
            for(int dx=0;dx<8;dx++) for(int dz=0;dz<8;dz++) {
                int cx=startX+dx,cz=startZ+dz;
                var region=regionDirectory.resolve("r."+Math.floorDiv(cx,32)+"."+Math.floorDiv(cz,32)+".mca");
                try(var file=new RandomAccessFile(region.toFile(),"r")) {
                    int index=Math.floorMod(cx,32)+Math.floorMod(cz,32)*32;
                    file.seek(index*4L); int location=file.readInt();
                    if(location==0) throw new IOException("Missing snapshot chunk "+cx+","+cz+" for "+id);
                    file.seek((location>>>8)*4096L); int length=file.readInt(),compression=file.readUnsignedByte();
                    byte[] bytes=new byte[length-1]; file.readFully(bytes);
                    InputStream stream=new ByteArrayInputStream(bytes);
                    stream=compression==2?new InflaterInputStream(stream):compression==1?new GZIPInputStream(stream):stream;
                    try(var in=new DataInputStream(stream)) {
                        int type=in.readUnsignedByte(); in.readUTF(); var root=read(in,type);
                        var level=map(map(root).get("Level"));
                        if(!level.get("xPos").value.equals(cx) || !level.get("zPos").value.equals(cz)) throw new IOException("Wrong chunk position");
                        if(!level.containsKey("Sections")) throw new IOException("Missing snapshot sections");
                    }
                    checked++;
                }
            }
            System.out.println("Snapshot verified: "+id+" "+m.get("name").value);
        }
        System.out.println("Verified "+checked+" snapshot chunks.");
    }
    static void inspectMisc(Path region) throws Exception {
        try(var file=new RandomAccessFile(region.toFile(),"r")) {
            for(int index=0;index<1024;index++) {
                file.seek(index*4L); int location=file.readInt(); if(location==0) continue;
                file.seek((location>>>8)*4096L); int length=file.readInt(); int compression=file.readUnsignedByte();
                byte[] bytes=new byte[length-1]; file.readFully(bytes);
                InputStream stream=new ByteArrayInputStream(bytes);
                stream=compression==2?new InflaterInputStream(stream):compression==1?new GZIPInputStream(stream):stream;
                try(var in=new DataInputStream(stream)) {
                    int type=in.readUnsignedByte(); in.readUTF(); var root=read(in,type);
                    var level=map(map(root).get("Level")); var entities=level.get("Entities"); if(entities==null) continue;
                    for(var entity:((ListTag)entities.value).values) {
                        var e=map(entity); var pos=(ListTag)e.get("Pos").value;
                        double x=(Double)pos.values.get(0).value,z=(Double)pos.values.get(2).value;
                        if(Math.abs(x+998)<8 && Math.abs(z+998)<8) System.out.println("POS "+pos+" ID "+e.get("id")+" TAGS "+e.get("Tags")+" NAME "+e.get("CustomName")+" HEALTH "+e.get("Health"));
                    }
                }
            }
        }
    }
    static void cleanEditor(Map<String,Tag> routes, Set<Integer> ids) {
        var draft=routes.get("draft");
        if(draft!=null && map(draft).get("id")!=null && ids.contains(map(draft).get("id").value)) routes.remove("draft");
        var editor=routes.get("editor");
        if(editor==null) return;
        var e=map(editor);
        for(String key:List.of("backup_draft","pending")) {
            var t=e.get(key); if(t!=null && map(t).get("id")!=null && ids.contains(map(t).get("id").value)) e.remove(key);
        }
        for(String key:List.of("history","redo")) {
            var t=e.get(key); if(t!=null) ((ListTag)t.value).values.removeIf(r->map(r).get("id")!=null && ids.contains(map(r).get("id").value));
        }
    }
}
