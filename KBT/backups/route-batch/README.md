Current source: `MCSRRanked-Windows-1.16.1-All/.minecraft/saves/Kremufka's Bastion Trainer/generated/minecraft/structures`. The user confirmed this folder. Current queue: 31 KBT exports, comprising 23 routes and 8 Movement Trials. The source world's datapack is linked to this project; separate world copies are not automatically updated.

Refresh the queue explicitly after adding files:

```powershell
java tools/ArchiveBridgeBackups.java --refresh-route-batch '<source structures folder>' '<world>/data/command_storage_kbt.dat' .
```

Refresh includes all distinct export identities from the chosen folder, so the existing in-game importer can compare/update previously imported entries as well as install new ones. The generated plan key identifies queue contents; count, dispatch and completion text are dynamic. Preparing the files does not modify world storage or enable autostart. Current direct-import validation: 29 exact NBT round trips and 1727 parsed values. Two files retain the booth loader. The previous 23-file manifest is retained under `backups/route-batch-previous-23`.

Historical notes about the initial 23-file batch follow.

Automatic execution is disabled at the user's request. The batch init and tick hooks have been removed from the datapack's load/tick functions. All batch functions, structures and saved progress remain available for future development. The workflow below describes the implementation while those hooks were enabled.

Manual forced import: `/function kbt:share/batch/force`. This explicitly resets the cursor to the first file and starts its own scheduled worker; it does not restore automatic load/tick hooks. It refuses to interrupt ongoing practice, generation, copying or imports. Once idle, it waits for an eligible player in a Nether lobby. It stops on completion or error and uses the existing importer to resolve duplicate share identities. This entry point exists in the project only; it is not deployed to KBT v0.9.

Performance update: the manual worker polls each tick instead of once per second. Compact payloads are passed directly into the existing validator/importer, preserving the generation and snapshot-binding pipeline. The current batch uses 21 direct payloads; the full snapshot and one compact file containing control characters retain their structure-loading paths. Files that cannot safely be represented in function commands always fall back to the original loader. Copy budgets and chunk-readiness checks remain unchanged. Failed eligibility checks back off for one second to avoid chat/CPU spam while waiting for an idle player.

`optimization.tsv` records each file's path and command count. `CheckBatchSnbt.java` uses Minecraft 1.16.1's own SNBT parser and binary NBT reader to assemble the generated commands and compare each direct payload with its source. All 21 payloads were exactly equal, including numeric types and metadata; all 1557 generated NBT values parsed successfully. End-to-end wall-clock performance still needs an in-game measurement.

`manifest.tsv` records source filenames, route names, duplicate checks and snapshot types. Files were copied byte for byte to `data/kbt/structures/batch_routes`. Existing share identities were checked before preparing the queue; none matched. Some route names already exist with different share identities; they remain separate entries. Source files are untouched.

`command_storage_kbt.before.dat` is a recovery copy of destination storage before the batch runs. The batch has not been executed or verified in-game by the agent.

On the next world load or `/reload`, the batch waits for an eligible player in a Nether lobby and idle import/practice systems. It then uses the existing sharing importer for each file, including its validation, free-ID allocation, generation, snapshot binding and duplicate comparison. The full Lodestone Cracksmoker snapshot uses the existing full-snapshot arena loader; it is never placed into the sharing booth.

The queue cursor and completion flag persist in `kbt:route_batch state`. Success or an already-current result advances the queue. Failed imports pause it at the current file, retaining completed entries. Reload resumes the current file; completed batches do not restart automatically. Progress and the final completion message appear in chat. Stay in the map until the completion message; the importer moves the player between the lobby and sharing booth.

Checks: `powershell -NoProfile -ExecutionPolicy Bypass -File tools/check-route-batch.ps1`. These validate file references and loading paths, not actual in-game import results.

Runtime correction: the first nine compact files completed successfully in v0.9. The original full-snapshot dispatcher tried to set structure-block size fields to 128 via NBT; it is now replaced with a direct call to `share/import/blocks/begin`. This avoids the structure block's NBT size handling and routes the snapshot into the existing arena loader. Resume with `/reload`, retaining cursor 9 and all previously imported entries.

A subsequent runtime log confirmed the full snapshot completed, but the batch had incorrectly paused during dispatch: its sampled phase was still 1 after the loader changed the live phase to 2 and booth state to 3. Booth-failure detection now checks the live phase as well. Reload retries cursor 9 through the existing share-identity lookup, then continues the queue without allocating a duplicate for that completed snapshot.
