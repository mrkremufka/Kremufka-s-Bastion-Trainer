scoreboard players set #sat_k kbt.settings 20
scoreboard players operation #sat_k kbt.settings -= #sat_food kbt.settings
scoreboard players operation #sat_need kbt.settings = @s kbt.saturation
scoreboard players operation #sat_need kbt.settings -= #sat_int kbt.settings
execute if score #sat_need kbt.settings matches 1.. run scoreboard players add #sat_need kbt.settings 1
execute if score #sat_need kbt.settings matches 1.. run scoreboard players operation #sat_need kbt.settings /= #sat_c2 kbt.settings
execute if score #sat_need kbt.settings > #sat_k kbt.settings run scoreboard players operation #sat_k kbt.settings = #sat_need kbt.settings
scoreboard players operation #sat_pred kbt.settings = #sat_k kbt.settings
scoreboard players operation #sat_pred kbt.settings *= #sat_c2 kbt.settings
scoreboard players operation #sat_pred kbt.settings += #sat_int kbt.settings
execute if score #sat_pred kbt.settings matches 21.. run scoreboard players set #sat_pred kbt.settings 20
scoreboard players remove #sat_k kbt.settings 1
function kbt:practice/saturation/give_sat
execute if score #sat_pred kbt.settings = @s kbt.saturation run effect clear @s minecraft:hunger
execute if score #sat_pred kbt.settings > @s kbt.saturation run effect give @s minecraft:hunger 1 255 true
