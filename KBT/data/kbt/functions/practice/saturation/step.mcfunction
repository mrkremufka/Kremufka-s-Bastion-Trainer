scoreboard players set #sat_build kbt.settings 0
execute unless score #sat_food kbt.settings matches 20 run scoreboard players set #sat_build kbt.settings 1
execute if score #sat_int kbt.settings < @s kbt.saturation run scoreboard players set #sat_build kbt.settings 1
execute if score #sat_build kbt.settings matches 1 run function kbt:practice/saturation/build_up
execute if score #sat_build kbt.settings matches 0 run effect give @s minecraft:hunger 1 255 true
