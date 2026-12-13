execute store result score #ri_page kbt.settings run data get storage kbt:route_info view.page
execute store result score #ri_pages kbt.settings run data get storage kbt:route_info view.record.info
data modify storage kbt:route_info display_queue set from storage kbt:route_info view.record.info
scoreboard players operation #ri_skip kbt.settings = #ri_page kbt.settings
scoreboard players remove #ri_skip kbt.settings 1
execute if score #ri_skip kbt.settings matches 1.. if data storage kbt:route_info display_queue[0] run function kbt:route_browser/catalog/info/skip
tellraw @s [{"text":"--- ","color":"aqua"},{"nbt":"view.record.name","storage":"kbt:route_info","color":"aqua"},{"text":" / Info ---","color":"aqua"}]
tellraw @s {"nbt":"display_queue[0]","storage":"kbt:route_info","color":"white"}
data modify storage kbt:route_info view.previous set value '{"text":"[<] ","color":"dark_gray"}'
execute if score #ri_page kbt.settings matches 2.. run data modify storage kbt:route_info view.previous set value '{"text":"[<] ","color":"gold","clickEvent":{"action":"run_command","value":"/trigger kbt.rb_info set 11"}}'
data modify storage kbt:route_info view.next set value '{"text":" [>]","color":"dark_gray"}'
execute if score #ri_page kbt.settings < #ri_pages kbt.settings run data modify storage kbt:route_info view.next set value '{"text":" [>]","color":"gold","clickEvent":{"action":"run_command","value":"/trigger kbt.rb_info set 12"}}'
scoreboard players enable @s kbt.rb_info
tellraw @s [{"nbt":"view.previous","storage":"kbt:route_info","interpret":true},{"text":"Page ","color":"yellow"},{"score":{"name":"#ri_page","objective":"kbt.settings"},"color":"yellow"},{"text":" / ","color":"yellow"},{"score":{"name":"#ri_pages","objective":"kbt.settings"},"color":"yellow"},{"nbt":"view.next","storage":"kbt:route_info","interpret":true}]
