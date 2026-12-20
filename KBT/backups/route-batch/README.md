Source: `KBT v0.9/generated/minecraft/structures`, 23 KBT exports. Destination: Kremufka's Bastion Trainer, whose datapack is linked to this project.

Automatic execution is disabled at the user's request. The batch init and tick hooks have been removed from the datapack's load/tick functions. All batch functions, structures and saved progress remain available for future development. The workflow below describes the implementation while those hooks were enabled.

`manifest.tsv` records source filenames, route names, duplicate checks and snapshot types. Files were copied byte for byte to `data/kbt/structures/batch_routes`. Existing share identities were checked before preparing the queue; none matched. Some route names already exist with different share identities; they remain separate entries. Source files are untouched.

`command_storage_kbt.before.dat` is a recovery copy of destination storage before the batch runs. The batch has not been executed or verified in-game by the agent.

On the next world load or `/reload`, the batch waits for an eligible player in a Nether lobby and idle import/practice systems. It then uses the existing sharing importer for each file, including its validation, free-ID allocation, generation, snapshot binding and duplicate comparison. The full Lodestone Cracksmoker snapshot uses the existing full-snapshot arena loader; it is never placed into the sharing booth.

The queue cursor and completion flag persist in `kbt:route_batch state`. Success or an already-current result advances the queue. Failed imports pause it at the current file, retaining completed entries. Reload resumes the current file; completed batches do not restart automatically. Progress and the final completion message appear in chat. Stay in the map until the completion message; the importer moves the player between the lobby and sharing booth.

Checks: `powershell -NoProfile -ExecutionPolicy Bypass -File tools/check-route-batch.ps1`. These validate file references and loading paths, not actual in-game import results.

Runtime correction: the first nine compact files completed successfully in v0.9. The original full-snapshot dispatcher tried to set structure-block size fields to 128 via NBT; it is now replaced with a direct call to `share/import/blocks/begin`. This avoids the structure block's NBT size handling and routes the snapshot into the existing arena loader. Resume with `/reload`, retaining cursor 9 and all previously imported entries.

A subsequent runtime log confirmed the full snapshot completed, but the batch had incorrectly paused during dispatch: its sampled phase was still 1 after the loader changed the live phase to 2 and booth state to 3. Booth-failure detection now checks the live phase as well. Reload retries cursor 9 through the existing share-identity lookup, then continues the queue without allocating a duplicate for that completed snapshot.
