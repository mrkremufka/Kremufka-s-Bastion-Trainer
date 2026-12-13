data modify storage kbt:route_text book set value {id:"minecraft:writable_book",Count:1b,Slot:0b,tag:{kbtRouteText:1b,display:{Name:'{"text":"Advanced Text JSON","color":"light_purple","italic":false}',Lore:['{"text":"Edit the JSON on page 1","color":"gray","italic":false}','{"text":"Supports #RRGGBB and custom formatting","color":"gray","italic":false}','{"text":"Done, do not Sign; then Apply Message","color":"yellow","italic":false}']}}}
data modify storage kbt:route_text book.tag.pages set value [""]
data modify storage kbt:route_text book.tag.pages[0] set from storage kbt:route_text pending.element.text.json
execute if data storage kbt:route_text pending.element.text{advanced:1} run data modify storage kbt:route_text book.tag.pages[0] set from storage kbt:route_text pending.element.text.value
function kbt:routes/creator/text/book_give
data modify storage kbt:route_text input_mode set value 1
tellraw @s {"text":"Advanced: edit the JSON on page 1 Any #RRGGBB color and text-component styles are supported Done, hold the book, then Apply Message Palette/style buttons return to plain-text mode","color":"light_purple"}
