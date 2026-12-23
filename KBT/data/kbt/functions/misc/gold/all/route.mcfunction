data modify storage kbt:gold_backups work.elements set value []
data modify storage kbt:gold_backups work.elements append from storage kbt:gold_backups work.routes[0].stages[].elements[{type:4,initial_block:"minecraft:gold_block"}]
execute if data storage kbt:gold_backups work.elements[0] run function kbt:misc/gold/all/element
data remove storage kbt:gold_backups work.routes[0]
execute if data storage kbt:gold_backups work.routes[0] run function kbt:misc/gold/all/route
