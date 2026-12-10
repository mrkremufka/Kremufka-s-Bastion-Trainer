execute in minecraft:the_nether run forceload add 1004 -1007
data modify storage kbt:loadouts runtime.items set from storage kbt:route_inv sort_items
execute in minecraft:the_nether if block 1004 255 -1007 minecraft:air run function kbt:loadout/restore
data remove storage kbt:loadouts runtime.items
tellraw @s {"text":"Cannot save: items changed (crafting, consuming, or dropping is not allowed). Restored your sorting items.","color":"red"}
function kbt:routes/practice/inv/sort/prompt
