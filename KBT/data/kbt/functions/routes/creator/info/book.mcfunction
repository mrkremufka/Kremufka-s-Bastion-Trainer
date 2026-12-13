data modify storage kbt:route_info book set value {id:"minecraft:writable_book",Count:1b,Slot:0b,tag:{kbtRouteInfo:1b,pages:[""],display:{Name:'{"text":"Route Info","color":"aqua","italic":false}',Lore:['{"text":"Write on multiple pages, up to 100","color":"gray","italic":false}','{"text":"Click Done, do not sign; then Apply Info","color":"yellow","italic":false}']}}}
data modify storage kbt:route_info book.tag.route_id set from storage kbt:routes draft.id
execute if data storage kbt:routes draft.info[0] run data modify storage kbt:route_info book.tag.pages set from storage kbt:routes draft.info
setblock 1004 255 -1007 minecraft:yellow_shulker_box
data modify block 1004 255 -1007 Items append from storage kbt:route_info book
clear @s minecraft:writable_book{kbtRouteInfo:1b}
loot give @s mine 1004 255 -1007 minecraft:stick{kbt_loadout_tool:1b}
data modify block 1004 255 -1007 Items set value []
setblock 1004 255 -1007 minecraft:air
data remove storage kbt:route_info book
scoreboard players enable @s kbt.rc_info
tellraw @s [{"text":"Write the route information across the book pages. Click Done (do not sign), hold the book, then ","color":"aqua"},{"text":"[Apply Info]","color":"green","clickEvent":{"action":"run_command","value":"/trigger kbt.rc_info set 2"}}]
