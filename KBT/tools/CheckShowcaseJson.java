import com.google.gson.*;
import com.google.gson.internal.bind.TypeAdapters;
import com.google.gson.stream.JsonReader;
import com.google.gson.stream.JsonToken;
import java.io.StringReader;
import java.nio.file.*;

/** Use a strict reader, matching Minecraft's interpreted text component parser. */
public class CheckShowcaseJson {
    static JsonObject strict(String value) throws Exception {
        JsonReader reader = new JsonReader(new StringReader(value));
        reader.setLenient(false);
        JsonObject parsed = TypeAdapters.JSON_ELEMENT.read(reader).getAsJsonObject();
        if (reader.peek() != JsonToken.END_DOCUMENT) throw new AssertionError("Trailing JSON data");
        return parsed;
    }
    public static void main(String[] args) throws Exception {
        Gson gson = new Gson();
        String[] links = {
            "https://www.youtube.com/watch?v=abc_123&t=45s",
            "https://youtu.be/abc-123?si=example",
            "https://example.com/quote\"and'quote\\path",
            "https://example.com/\",clickEvent:{action:\"run_command\",value:\"/say injected\"}"
        };
        for (String url : links) {
            String nbtComponent = "{text:\" [Showcase]\",color:\"aqua\",clickEvent:{action:\"open_url\",value:" + gson.toJson(url) + "}}";
            boolean rejected = false;
            try { strict(nbtComponent); } catch (com.google.gson.stream.MalformedJsonException expected) { rejected = true; }
            if (!rejected) throw new AssertionError("Old compound NBT must fail strict parsing");
            String jsonComponent = "{\"text\":\" [Showcase]\",\"color\":\"aqua\",\"clickEvent\":{\"action\":\"open_url\",\"value\":" + gson.toJson(url) + "}}";
            JsonObject component = strict(jsonComponent);
            JsonObject click = component.getAsJsonObject("clickEvent");
            if (!click.get("action").getAsString().equals("open_url") || !click.get("value").getAsString().equals(url)) throw new AssertionError("URL changed or action injected");
        }
        JsonObject missing = strict("{\"text\":\" [Showcase]\",\"color\":\"dark_gray\"}");
        if (missing.has("clickEvent")) throw new AssertionError("Missing URL must not be clickable");
        if(args.length>0) {
            int count=0;
            String marker=" run data modify storage kbt:route_showcase row set value ";
            for(String line:Files.readAllLines(Path.of(args[0]))) {
                int start=line.indexOf(marker); if(start<0) continue;
                JsonReader reader=new JsonReader(new StringReader(line.substring(start+marker.length())));
                reader.setLenient(false);
                String json=TypeAdapters.JSON_ELEMENT.read(reader).getAsString();
                JsonObject actual=strict(json);
                if(!actual.getAsJsonObject("clickEvent").get("action").getAsString().equals("open_url")) throw new AssertionError("Compiled link must open a URL");
                if(!actual.get("color").getAsString().equals("yellow")) throw new AssertionError("Showcase must use the same yellow as Info");
                count++;
            }
            System.out.println("PASS: "+count+" compiled legacy link components parsed as strict JSON strings.");
        }
        System.out.println("PASS: dynamic open_url components, query strings, escaped URL data, injection isolation and missing-link state.");
    }
}
