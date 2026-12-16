data modify storage kbt:savestate_library pending set from storage kbt:savestate_library unsaved
execute store result score #ss_slot kbt.settings run data get storage kbt:savestate_library pending.slot
scoreboard players set #ss_archive_job kbt.settings 1
title @s actionbar {"text":"Saving savestate","color":"aqua"}
function kbt:savestate/archive/queue
