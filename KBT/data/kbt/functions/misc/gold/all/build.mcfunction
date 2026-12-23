# One snapshot, one stage and one result. Combine only mandatory gold-break tasks.
data modify storage kbt:route_runtime found.practice_all set value 1b
data modify storage kbt:route_runtime found.gold_mode set value 1
data modify storage kbt:gold_backups work set value {routes:[]}
data modify storage kbt:gold_backups work.rules set value []
data modify storage kbt:gold_backups work.rules append from storage kbt:route_runtime found.stages[].elements[{type:15}]
data modify storage kbt:gold_backups work.rules append from storage kbt:route_runtime found.stages[].elements[{type:17}]
execute if score #rc_target kbt.settings matches 2000011 run data modify storage kbt:gold_backups work.routes set from storage kbt:gold_backups bridge
execute if score #rc_target kbt.settings matches 2000012 run data modify storage kbt:gold_backups work.routes set from storage kbt:gold_backups housing
execute if score #rc_target kbt.settings matches 2000013 run data modify storage kbt:gold_backups work.routes set from storage kbt:gold_backups treasure
execute if score #rc_target kbt.settings matches 2000014 run data modify storage kbt:gold_backups work.routes set from storage kbt:gold_backups stables
data modify storage kbt:route_runtime found.stages set value [{index:1,elements:[]}]
data modify storage kbt:route_runtime found.stages[0].elements append from storage kbt:gold_backups work.rules[]
scoreboard players set #gb_gold_count kbt.settings 0
execute if data storage kbt:gold_backups work.routes[0] run function kbt:misc/gold/all/route
execute store result storage kbt:route_runtime found.practice_gold_total int 1 run scoreboard players get #gb_gold_count kbt.settings
execute if score #rc_target kbt.settings matches 2000011 run data modify storage kbt:route_runtime found.name set value "Bridge - All backups"
execute if score #rc_target kbt.settings matches 2000012 run data modify storage kbt:route_runtime found.name set value "Housing - All backups"
execute if score #rc_target kbt.settings matches 2000013 run data modify storage kbt:route_runtime found.name set value "Treasure - All backups"
execute if score #rc_target kbt.settings matches 2000014 run data modify storage kbt:route_runtime found.name set value "Stables - All backups"
data modify storage kbt:route_runtime found.finish.stage set value 1
data remove storage kbt:route_runtime found.checkpoint_chain
data remove storage kbt:route_runtime found.checkpoint_regenerate
data remove storage kbt:gold_backups work
