Showcase uses a serialized JSON string in `record.showcase_json`, interpreted in the Route Browser row. It opens the URL directly through `open_url`; there is no intermediate chat URL message. A route without a link receives an inactive gray label.

Minecraft 1.16.1 interprets NBT text through a strict JSON reader. A compound's SNBT representation (`{text:...}`) is not valid JSON. The earlier Gson test incorrectly accepted it through a lenient reader; the revised test uses the strict adapter and explicitly rejects that representation.

The editor supplies a writable book containing a ready-made JSON component. Replace only the URL, leaving quotes and brackets intact, click Done without signing, then Apply Showcase. A temporary sign resolves the component before it is saved; an empty page removes it. Showcase metadata changes update the saved Custom Route without committing unrelated draft edits.

Active Showcase buttons use yellow, matching Info; missing links remain gray. Existing plain-URL metadata remains untouched. `legacy.mcfunction` supplies yellow components for known existing URLs, including the current saved YouTube link, and display overrides for saved aqua components found in the snapshot. To compile other legacy URLs from a world storage snapshot:

```powershell
java tools/ArchiveBridgeBackups.java --compile-showcase '<world>/data/command_storage_kbt.dat' data/kbt/functions/route_browser/catalog/showcase/legacy.mcfunction
```

This writes datapack code, not world data. It replaces the legacy lookup table; compile from the intended world's current storage. New links saved through the book template do not need this step.

Validation:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools/check-showcase.ps1
java --class-path '<Minecraft libraries>/com/google/code/gson/gson/2.8.0/gson-2.8.0.jar' tools/CheckShowcaseJson.java data/kbt/functions/route_browser/catalog/showcase/legacy.mcfunction
```

No changes are deployed to KBT v0.9 without the user's explicit instruction. Actual browser opening and the book helper still require an in-game check.
