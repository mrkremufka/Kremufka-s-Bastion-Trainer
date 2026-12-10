execute store result score #sat_food kbt.settings run data get entity @s foodLevel
execute store result score #sat_x100 kbt.settings run data get entity @s foodSaturationLevel 100
scoreboard players operation #sat_int kbt.settings = #sat_x100 kbt.settings
scoreboard players operation #sat_int kbt.settings /= #sat_c100 kbt.settings
scoreboard players operation #sat_frac kbt.settings = #sat_x100 kbt.settings
scoreboard players operation #sat_frac kbt.settings %= #sat_c100 kbt.settings
scoreboard players operation #sat_target_x100 kbt.settings = @s kbt.saturation
scoreboard players operation #sat_target_x100 kbt.settings *= #sat_c100 kbt.settings
scoreboard players set #sat_ready kbt.settings 0
execute if score #sat_food kbt.settings matches 20 if score #sat_x100 kbt.settings = #sat_target_x100 kbt.settings run scoreboard players set #sat_ready kbt.settings 1
