Bridge gold backups archived on 2026-12-20 from Kremufka's Bastion Trainer.

| Original custom ID | Name |
| --- | --- |
| 22 | Bridge backups - bank |
| 24 | Bridge backups - 3 on right side |
| 25 | Bridge backups - super deep 2 blocks |
| 26 | Bridge backups - rred's backups |

`routes.nbt` is a gzip-compressed NBT compound containing `bridge`, a list of the four complete original route records. Original IDs are preserved as metadata in this archive, outside the custom route ID allocator.

In the world, the same records are stored in `kbt:gold_backups bridge`. They are removed from `kbt:routes records` and matching draft/editor history references, freeing the custom IDs. ID 23 (Housing backups) is preserved. Catalogue revision is incremented so the browser rebuilds its list.

This is archived route data for future backup-training integration; no backup training menu has been added yet.

`command_storage_kbt.before.dat` is the complete original storage snapshot for recovery. `command_storage_kbt.after.dat` is the verified migrated snapshot. Do not restore the full snapshot over a world that has since made progress without reviewing the consequences.

The actual installed migration uses `command_storage_kbt.latest.before.dat` and `command_storage_kbt.latest.after.dat`, refreshed after the player left the world. The installed file's SHA256 was verified while holding the world's session lock exclusively.

The migration tool verifies lossless NBT parsing, unchanged unrelated storage and custom routes, complete archived data, and retention of ID 23. Run only with Minecraft closed:

```powershell
java tools/ArchiveBridgeBackups.java input.dat output.dat routes.nbt
```
