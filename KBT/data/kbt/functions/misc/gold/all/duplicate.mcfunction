data modify storage kbt:gold_backups work.position set from storage kbt:gold_backups work.element.block_pos
execute store success score #gb_position_diff kbt.settings run data modify storage kbt:gold_backups work.position set from storage kbt:gold_backups work.scan[0].block_pos
execute if score #gb_position_diff kbt.settings matches 0 run scoreboard players set #gb_duplicate kbt.settings 1
data remove storage kbt:gold_backups work.scan[0]
execute unless score #gb_duplicate kbt.settings matches 1 if data storage kbt:gold_backups work.scan[0] run function kbt:misc/gold/all/duplicate
