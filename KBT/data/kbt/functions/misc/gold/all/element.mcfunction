data modify storage kbt:gold_backups work.element set from storage kbt:gold_backups work.elements[0]
data modify storage kbt:gold_backups work.element.stage set value 1
data modify storage kbt:gold_backups work.scan set value []
data modify storage kbt:gold_backups work.scan append from storage kbt:route_runtime found.stages[0].elements[{type:4}]
scoreboard players set #gb_duplicate kbt.settings 0
execute if data storage kbt:gold_backups work.scan[0] run function kbt:misc/gold/all/duplicate
execute unless score #gb_duplicate kbt.settings matches 1 run data modify storage kbt:route_runtime found.stages[0].elements append from storage kbt:gold_backups work.element
execute unless score #gb_duplicate kbt.settings matches 1 run scoreboard players add #gb_gold_count kbt.settings 1
data remove storage kbt:gold_backups work.elements[0]
execute if data storage kbt:gold_backups work.elements[0] run function kbt:misc/gold/all/element
