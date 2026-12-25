data modify storage kbt:route_showcase book set value {id:"minecraft:writable_book",Count:1b,Slot:0b,tag:{kbtRouteShowcase:1b,pages:['{"text":" [Showcase]","color":"yellow","clickEvent":{"action":"open_url","value":"https://PASTE_LINK_HERE"}}'],display:{Name:'{"text":"Showcase Link","color":"aqua","italic":false}',Lore:['{"text":"Replace https://PASTE_LINK_HERE with your URL","color":"gray","italic":false}','{"text":"Keep the template; Done, then Apply Showcase","color":"yellow","italic":false}']}}}
data modify storage kbt:route_showcase book.tag.route_id set from storage kbt:routes draft.id
data modify storage kbt:route_showcase book.tag.route_generation set from storage kbt:routes draft.generation
data modify storage kbt:route_showcase input set from storage kbt:routes draft
function kbt:route_browser/catalog/showcase/component
execute if data storage kbt:routes draft.showcase run data modify storage kbt:route_showcase book.tag.pages[0] set from storage kbt:route_showcase row
execute if data storage kbt:routes draft.showcase_json run data modify storage kbt:route_showcase book.tag.pages[0] set from storage kbt:routes draft.showcase_json
setblock 1004 255 -1007 minecraft:yellow_shulker_box
data modify block 1004 255 -1007 Items append from storage kbt:route_showcase book
clear @s minecraft:writable_book{kbtRouteShowcase:1b}
loot give @s mine 1004 255 -1007 minecraft:stick{kbt_loadout_tool:1b}
data modify block 1004 255 -1007 Items set value []
setblock 1004 255 -1007 minecraft:air
data remove storage kbt:route_showcase book
scoreboard players enable @s kbt.rc_info
tellraw @s [{"text":"Replace only the address after value in the book template. Keep the quotes and brackets. Empty the page to remove the link. Click Done without signing, hold the book, then ","color":"aqua"},{"text":"[Apply Showcase]","color":"green","clickEvent":{"action":"run_command","value":"/trigger kbt.rc_info set 4"}}]
