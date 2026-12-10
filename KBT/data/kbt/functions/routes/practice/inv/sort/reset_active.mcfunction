data modify storage kbt:route_inv key set from storage kbt:route_inv sort_key
scoreboard players set #ri_op kbt.settings 2
function kbt:routes/practice/inv/scan
data modify storage kbt:route_inv sort_items set from storage kbt:route_inv sort_default
execute in minecraft:the_nether run forceload add 1004 -1007
data modify storage kbt:loadouts runtime.items set from storage kbt:route_inv sort_default
execute in minecraft:the_nether if block 1004 255 -1007 minecraft:air run function kbt:loadout/restore
data remove storage kbt:loadouts runtime.items
tellraw @s {"text":"Reset items to the route author's default layout.","color":"yellow"}
function kbt:routes/practice/inv/sort/prompt
