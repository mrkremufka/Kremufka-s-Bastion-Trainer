data modify storage kbt:route_text book set value {id:"minecraft:writable_book",Count:1b,Slot:0b,tag:{kbtRouteText:1b,display:{Name:'{"text":"Text Message","color":"aqua","italic":false}',Lore:['{"text":"Write your message on the first page","color":"gray","italic":false}','{"text":"Close with Done; do not sign","color":"yellow","italic":false}','{"text":"Hold this book, then click Apply Message","color":"gray","italic":false}']}}}
data modify storage kbt:route_text book.tag.pages set value [""]
execute unless data storage kbt:route_text pending.element.text{advanced:1} run data modify storage kbt:route_text book.tag.pages[0] set from storage kbt:route_text pending.element.text.value
execute if data storage kbt:route_text pending.element.text{advanced:1} if data storage kbt:route_text pending.element.text.plain run data modify storage kbt:route_text book.tag.pages[0] set from storage kbt:route_text pending.element.text.plain
function kbt:routes/creator/text/book_give
data modify storage kbt:route_text input_mode set value 0
tellraw @s [{"text":"Edit the message on page 1 of Text Message, close with Done (do not Sign), hold it in your main hand, then ","color":"aqua"},{"text":"[Apply Message]","color":"green","clickEvent":{"action":"run_command","value":"/trigger kbt.rc_menu set 51"}}]
