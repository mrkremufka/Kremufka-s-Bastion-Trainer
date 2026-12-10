scoreboard players set #ri_sort_from_run kbt.settings 0
execute if score #rp_active kbt.settings matches 1 run scoreboard players set #ri_sort_from_run kbt.settings 1
data modify storage kbt:route_inv sort_default set from storage kbt:route_inv target.start_inventory
data modify storage kbt:route_inv sort_key set from storage kbt:route_inv key
data modify storage kbt:route_inv sort_name set value "Route"
execute if data storage kbt:route_inv target.name run data modify storage kbt:route_inv sort_name set from storage kbt:route_inv target.name
function kbt:routes/practice/stop
tag @s remove kbt.rp_respawn
tag @s remove kbt.rp_phase_respawn
scoreboard players set @s kbt.run 0
function kbt:practice/clear_drops
function kbt:routes/practice/lobby_teleport
execute in minecraft:the_nether at @s run function kbt:practice/extinguish
gamemode adventure @s
effect give @s minecraft:saturation 1 0 true
scoreboard players set @s kbt.ri_sort 1
data modify storage kbt:route_inv key set from storage kbt:route_inv sort_key
scoreboard players set #ri_op kbt.settings 0
function kbt:routes/practice/inv/scan
scoreboard players set #ri_override_valid kbt.settings 0
execute if data storage kbt:route_inv found.items[0] if data storage kbt:route_inv found.source run data modify storage kbt:route_inv cmp set from storage kbt:route_inv found.source
execute if data storage kbt:route_inv found.items[0] if data storage kbt:route_inv found.source store success score #ri_src_diff kbt.settings run data modify storage kbt:route_inv cmp set from storage kbt:route_inv sort_default
execute if data storage kbt:route_inv found.items[0] if data storage kbt:route_inv found.source if score #ri_src_diff kbt.settings matches 0 run scoreboard players set #ri_override_valid kbt.settings 1
data remove storage kbt:route_inv cmp
execute if score #ri_override_valid kbt.settings matches 1 run data modify storage kbt:route_inv sort_items set from storage kbt:route_inv found.items
execute unless score #ri_override_valid kbt.settings matches 1 run data modify storage kbt:route_inv sort_items set from storage kbt:route_inv sort_default
data modify storage kbt:loadouts runtime.items set from storage kbt:route_inv sort_items
execute in minecraft:the_nether if block 1004 255 -1007 minecraft:air run function kbt:loadout/restore
data remove storage kbt:loadouts runtime.items
function kbt:routes/practice/inv/sort/prompt
