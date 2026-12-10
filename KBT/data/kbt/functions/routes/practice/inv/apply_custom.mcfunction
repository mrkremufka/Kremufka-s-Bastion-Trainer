data modify storage kbt:route_inv target set from storage kbt:route_practice route
function kbt:routes/practice/inv/key_from_target
scoreboard players set #ri_op kbt.settings 0
function kbt:routes/practice/inv/scan
scoreboard players set #ri_override_valid kbt.settings 0
execute if data storage kbt:route_inv found.items[0] if data storage kbt:route_inv found.source run data modify storage kbt:route_inv cmp set from storage kbt:route_inv found.source
execute if data storage kbt:route_inv found.items[0] if data storage kbt:route_inv found.source store success score #ri_src_diff kbt.settings run data modify storage kbt:route_inv cmp set from storage kbt:route_practice route.start_inventory
execute if data storage kbt:route_inv found.items[0] if data storage kbt:route_inv found.source if score #ri_src_diff kbt.settings matches 0 run scoreboard players set #ri_override_valid kbt.settings 1
data remove storage kbt:route_inv cmp
data remove storage kbt:loadouts runtime.items
execute if score #ri_override_valid kbt.settings matches 1 run data modify storage kbt:loadouts runtime.items set from storage kbt:route_inv found.items
execute unless score #ri_override_valid kbt.settings matches 1 run data modify storage kbt:loadouts runtime.items set from storage kbt:route_practice route.start_inventory
execute in minecraft:the_nether run forceload add 1004 -1007
execute if data storage kbt:loadouts runtime.items in minecraft:the_nether if block 1004 255 -1007 minecraft:air run function kbt:loadout/restore
execute if data storage kbt:loadouts runtime.items in minecraft:the_nether unless block 1004 255 -1007 minecraft:air run tellraw @s {"text":"Loadout helper position is blocked Inventory was kept unchanged","color":"red"}
data remove storage kbt:loadouts runtime.items
