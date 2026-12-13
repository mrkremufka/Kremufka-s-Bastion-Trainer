setblock 1004 255 -1007 minecraft:yellow_shulker_box
data modify block 1004 255 -1007 Items append from storage kbt:route_text book
clear @s minecraft:writable_book{kbtRouteText:1b}
loot give @s mine 1004 255 -1007 minecraft:stick{kbt_loadout_tool:1b}
data modify block 1004 255 -1007 Items set value []
setblock 1004 255 -1007 minecraft:air
data remove storage kbt:route_text book
