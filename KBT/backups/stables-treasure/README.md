Treasure and Stables backups archived on 2026-12-20.

| Original Custom Route ID | Backup | Runtime identity |
| --- | --- | --- |
| 22 | Treasure backups - Right rampart | 2000008 |
| 23 | Treasure backups - Left rampart | 2000009 |
| 24 | Stables backups - Good gap blocks | 2000010 |

`routes.nbt` contains complete original records under `treasure` and `stables`. These same lists are stored in `kbt:gold_backups`, outside Custom Routes. Matching editor references were cleared and catalogue revision incremented. Bridge, Housing, unrelated routes and other storage were verified unchanged.

`command_storage_kbt.before.dat` is the full recovery snapshot; `command_storage_kbt.after.dat` is the installed migration. Installation held an exclusive world session lock and verified source and installed hashes. All 192 snapshot chunks were checked. New snapshot saves use Z=201536 to protect the archived snapshot planes when Custom Route IDs are reused.

The existing command `function kbt:misc/gold/start` opens the menu for the selected Misc Practice bastion and mode. Treasure offers two backups and All; Stables offers its one backup and All. All draws only from that bastion, without replacement. In-game verification is still needed after reload.
