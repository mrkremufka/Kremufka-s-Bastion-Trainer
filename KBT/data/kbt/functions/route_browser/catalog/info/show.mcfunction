data modify storage kbt:route_info view.owner set from entity @s UUID
data modify storage kbt:route_info view.page set value 1
execute if data storage kbt:route_info view.record.info[0] run function kbt:route_browser/catalog/info/render
execute unless data storage kbt:route_info view.record.info[0] run tellraw @s {"text":"The author has not added any information for this route.","color":"gray"}
