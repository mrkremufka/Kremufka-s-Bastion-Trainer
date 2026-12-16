function kbt:savestate/rules_begin
execute positioned ~ ~ ~ as @e[type=!minecraft:player,dx=127,dy=127,dz=127] run function kbt:savestate/discard_entity
scoreboard players set #ss_tile_load kbt.settings 1
function kbt:savestate/archive/tiles
execute as @e[type=!minecraft:player,dx=127,dy=127,dz=127] run function kbt:savestate/archive/protect_entity
function kbt:savestate/clear_helper_drops
function kbt:savestate/rules_end
setblock ~-4 ~ ~ minecraft:bedrock
function kbt:savestate/library/commit
data remove storage kbt:savestate_library unsaved
tag @a remove kbt.ss_unsaved
execute unless score #reverse_savestate kbt.settings matches 1 run tellraw @a[tag=kbt.ss_archive_user] [{"text":"Savestate saved. ","color":"green"},{"text":"Shift + drop your selected savestate tool to restore, or use Save Start in the lobby.","color":"gray"}]
execute if score #reverse_savestate kbt.settings matches 1 run tellraw @a[tag=kbt.ss_archive_user] [{"text":"Savestate saved. ","color":"green"},{"text":"Drop your selected savestate tool without Shift to restore, or use Save Start in the lobby.","color":"gray"}]
execute as @a[tag=kbt.ss_archive_user] at @s run playsound minecraft:block.note_block.pling master @s ~ ~ ~ 0.5 1.5
function kbt:savestate/archive/unload
function kbt:savestate/archive/finish
