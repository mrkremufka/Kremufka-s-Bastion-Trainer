Housing backups archived on 2026-12-20 from Kremufka's Bastion Trainer.

| Original Custom Route ID | Backup | Runtime identity |
| --- | --- | --- |
| 22 | Housing backups - 5 block dig | 2000005 |
| 23 | Housing backups - 1 block left rampart | 2000006 |
| 24 | Housing backups - 4 back | 2000007 |

`routes.nbt` contains the three complete route records under `housing`. The same records live in `kbt:gold_backups housing`, outside Custom Routes. Matching editor references were cleared and catalogue revision incremented. Existing Bridge records were preserved byte for byte.

`command_storage_kbt.before.dat` and `command_storage_kbt.after.dat` are the full recovery and migrated snapshots. The world was updated under an exclusive session lock after checking that its SHA256 still matched the original. The installed SHA256 was verified.

Validation checked all 192 snapshot chunks and unchanged unrelated storage/catalogue records. Physical snapshots keep their recorded `layout.snapshot_z`. New Custom Route saves use Z=201024 so reusing IDs 22, 23 and 24 cannot overwrite Housing snapshots.

Select Housing in Misc Practice, select Learning/Practice, then run `function kbt:misc/gold/start` from the command block. The chat menu offers each backup and All in random order without replacement. In-game menu and completion checks remain necessary after reload.
