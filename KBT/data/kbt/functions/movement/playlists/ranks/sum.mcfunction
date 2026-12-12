data modify storage kbt:route_rank thresholds set value {enabled:0b}
scoreboard players set #mr_iron kbt.settings 0
scoreboard players set #mr_gold kbt.settings 0
scoreboard players set #mr_emerald kbt.settings 0
scoreboard players set #mr_diamond kbt.settings 0
scoreboard players set #mr_netherite kbt.settings 0
scoreboard players set #mr_tas kbt.settings 0
execute if data storage kbt:movement_rank queue[0] run function kbt:movement/playlists/ranks/sum_next
execute if score #mr_iron kbt.settings matches 1.. store result storage kbt:route_rank thresholds.iron int 1 run scoreboard players get #mr_iron kbt.settings
execute if score #mr_iron kbt.settings matches 1.. run data modify storage kbt:route_rank thresholds.enabled set value 1b
execute if score #mr_gold kbt.settings matches 1.. store result storage kbt:route_rank thresholds.gold int 1 run scoreboard players get #mr_gold kbt.settings
execute if score #mr_gold kbt.settings matches 1.. run data modify storage kbt:route_rank thresholds.enabled set value 1b
execute if score #mr_emerald kbt.settings matches 1.. store result storage kbt:route_rank thresholds.emerald int 1 run scoreboard players get #mr_emerald kbt.settings
execute if score #mr_emerald kbt.settings matches 1.. run data modify storage kbt:route_rank thresholds.enabled set value 1b
execute if score #mr_diamond kbt.settings matches 1.. store result storage kbt:route_rank thresholds.diamond int 1 run scoreboard players get #mr_diamond kbt.settings
execute if score #mr_diamond kbt.settings matches 1.. run data modify storage kbt:route_rank thresholds.enabled set value 1b
execute if score #mr_netherite kbt.settings matches 1.. store result storage kbt:route_rank thresholds.netherite int 1 run scoreboard players get #mr_netherite kbt.settings
execute if score #mr_netherite kbt.settings matches 1.. run data modify storage kbt:route_rank thresholds.enabled set value 1b
execute if score #mr_tas kbt.settings matches 1.. store result storage kbt:route_rank thresholds.tas int 1 run scoreboard players get #mr_tas kbt.settings
execute if score #mr_tas kbt.settings matches 1.. run data modify storage kbt:route_rank thresholds.enabled set value 1b
