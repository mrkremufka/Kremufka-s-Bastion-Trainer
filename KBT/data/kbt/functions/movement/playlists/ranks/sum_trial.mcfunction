scoreboard players set #mr_value kbt.settings 0
execute store result score #mr_value kbt.settings run data get storage kbt:route_runtime found.rank_thresholds.iron
execute if score #mr_value kbt.settings matches 1..8640000 run scoreboard players operation #mr_iron kbt.settings += #mr_value kbt.settings
scoreboard players set #mr_value kbt.settings 0
execute store result score #mr_value kbt.settings run data get storage kbt:route_runtime found.rank_thresholds.gold
execute if score #mr_value kbt.settings matches 1..8640000 run scoreboard players operation #mr_gold kbt.settings += #mr_value kbt.settings
scoreboard players set #mr_value kbt.settings 0
execute store result score #mr_value kbt.settings run data get storage kbt:route_runtime found.rank_thresholds.emerald
execute if score #mr_value kbt.settings matches 1..8640000 run scoreboard players operation #mr_emerald kbt.settings += #mr_value kbt.settings
scoreboard players set #mr_value kbt.settings 0
execute store result score #mr_value kbt.settings run data get storage kbt:route_runtime found.rank_thresholds.diamond
execute if score #mr_value kbt.settings matches 1..8640000 run scoreboard players operation #mr_diamond kbt.settings += #mr_value kbt.settings
scoreboard players set #mr_value kbt.settings 0
execute store result score #mr_value kbt.settings run data get storage kbt:route_runtime found.rank_thresholds.netherite
execute if score #mr_value kbt.settings matches 1..8640000 run scoreboard players operation #mr_netherite kbt.settings += #mr_value kbt.settings
scoreboard players set #mr_value kbt.settings 0
execute store result score #mr_value kbt.settings run data get storage kbt:route_runtime found.rank_thresholds.tas
execute if score #mr_value kbt.settings matches 1..8640000 run scoreboard players operation #mr_tas kbt.settings += #mr_value kbt.settings
