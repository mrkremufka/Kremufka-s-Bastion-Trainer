scoreboard players set #sat_drain_zero kbt.settings 0
execute if score #sat_food kbt.settings matches 20 run scoreboard players operation #sat_cost_zero kbt.settings = #sat_int kbt.settings
execute if score #sat_food kbt.settings matches 20 run scoreboard players add #sat_cost_zero kbt.settings 1
scoreboard players operation #sat_odd kbt.settings = @s kbt.saturation
scoreboard players operation #sat_odd kbt.settings %= #sat_c2 kbt.settings
execute if score #sat_food kbt.settings matches 20 run scoreboard players operation #sat_cost_zero kbt.settings += #sat_odd kbt.settings
scoreboard players set #sat_cost_max kbt.settings 20
scoreboard players operation #sat_cost_max kbt.settings -= @s kbt.saturation
execute if score #sat_food kbt.settings matches 20 if score #sat_cost_zero kbt.settings < #sat_cost_max kbt.settings run scoreboard players set #sat_drain_zero kbt.settings 1
execute if score #sat_drain_zero kbt.settings matches 1 run effect give @s minecraft:hunger 1 255 true
execute if score #sat_drain_zero kbt.settings matches 0 run effect give @s minecraft:saturation 1 19 true
execute if score #sat_drain_zero kbt.settings matches 0 if score @s kbt.saturation matches 20 run effect clear @s minecraft:hunger
execute if score #sat_drain_zero kbt.settings matches 0 if score @s kbt.saturation matches ..19 run effect give @s minecraft:hunger 1 255 true
