execute if score #ss_slot kbt.settings matches 1 run data modify storage kbt:savestate_library pending set from storage kbt:savestate_library snapshots[0]
execute if score #ss_slot kbt.settings matches 2 run data modify storage kbt:savestate_library pending set from storage kbt:savestate_library snapshots[1]
execute if score #ss_slot kbt.settings matches 3 run data modify storage kbt:savestate_library pending set from storage kbt:savestate_library snapshots[2]
execute if score #ss_slot kbt.settings matches 4 run data modify storage kbt:savestate_library pending set from storage kbt:savestate_library snapshots[3]
execute if score #ss_slot kbt.settings matches 5 run data modify storage kbt:savestate_library pending set from storage kbt:savestate_library snapshots[4]
execute if score #ss_slot kbt.settings matches 6 run data modify storage kbt:savestate_library pending set from storage kbt:savestate_library snapshots[5]
execute if score #ss_slot kbt.settings matches 7 run data modify storage kbt:savestate_library pending set from storage kbt:savestate_library snapshots[6]
execute if score #ss_slot kbt.settings matches 8 run data modify storage kbt:savestate_library pending set from storage kbt:savestate_library snapshots[7]
execute if score #ss_slot kbt.settings matches 9 run data modify storage kbt:savestate_library pending set from storage kbt:savestate_library snapshots[8]
execute if score #ss_slot kbt.settings matches 10 run data modify storage kbt:savestate_library pending set from storage kbt:savestate_library snapshots[9]
execute if score #ss_slot kbt.settings matches 11 run data modify storage kbt:savestate_library pending set from storage kbt:savestate_library snapshots[10]
execute if score #ss_slot kbt.settings matches 12 run data modify storage kbt:savestate_library pending set from storage kbt:savestate_library snapshots[11]
scoreboard players set #ss_archive_job kbt.settings 3
title @s actionbar {"text":"Loading savestate into route start","color":"aqua"}
function kbt:savestate/archive/queue
