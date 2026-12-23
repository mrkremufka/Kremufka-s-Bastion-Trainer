Command block (Impulse, Needs Redstone):

```mcfunction
function kbt:misc/gold/start
```

Run `/reload` after updating the datapack. The command block opens the menu for the nearest player within eight blocks. A player can also call `/function kbt:misc/gold/start` directly.

The menu reads the Misc Practice bastion and Learning/Practice selectors. Bridge provides Bank, 3 on right side, Super deep 2 blocks, Rred's backups, and All. Housing provides 5 block dig, 1 block left rampart, 4 back, and All. All shuffles the selected bastion's backups once and starts the next after each completion. Returning to the lobby, stopping, death, or a failed layout copy cancels the session. Restarting the current backup retains the remaining queue and selected mode. Changing selectors invalidates an already-open menu.

These individual/All selections now apply to Learning only. Practice offers one combined attempt for the selected bastion: it merges all mandatory gold-break targets, deduplicates block coordinates, materializes those gold blocks in one arena, and finishes automatically only when all targets have been mined and the player has picked up at least that many gold-block items. It does not reload or teleport between backup locations. The merged gold counts are Bridge 12, Housing 5, Treasure 2, Stables 2. The Housing records share one target, counted once.

Practice uses private runtime identities 2000011 (Bridge), 2000012 (Housing), 2000013 (Treasure), 2000014 (Stables), with snapshots sourced from existing archived records. The lobby function starts Practice directly from the selected bastion, without a chat menu or instructional chat messages. Learning retains its menu. Restarting restores the one combined scenario and resets pickup progress. Completion does not depend on retaining the Learning queue/session tag, so it also works after death and retry.

Treasure provides Right rampart, Left rampart and All. Stables provides Good gap blocks and All. All uses only the selected bastion's backups, including the single-entry Stables pool.

Learning shows recorded route particles. Practice hides route particles and the target locator. Their PB definitions include the mode so results remain separate.

The archived records remain outside `kbt:routes records`. Private runtime IDs 2000001..2000004 resolve from `kbt:gold_backups bridge`; 2000005..2000007 from `housing`; 2000008..2000009 from `treasure`; 2000010 from `stables`. They never reserve Custom Route IDs. Original snapshot IDs and Z coordinates are retained; archive records are not modified during practice.

New snapshot saves use `kbt:gold_backups snapshot_write_z` (fallback Z=200512) and commit the actual coordinate to `layout.snapshot_z`. Existing snapshots without that field still load at Z=200000. Archiving Housing advanced the write plane to Z=201024; archiving Treasure and Stables advanced it to Z=201536. This protects archived snapshots when their former Custom Route IDs are reused. The existing two-bank save scheme remains in use.

Validation:

```powershell
powershell -File tools/check-gold-practice.ps1
java tools/ArchiveBridgeBackups.java --verify-snapshots backups/bridge/routes.nbt '<world>/DIM-1/region'
```

The static checks do not replace an in-game test of menu clicks, route completion, both modes, All progression, restart/cancel, and saving/loading a reused Custom Route ID.
