execute if score #gp_generation kbt.settings matches 1 run function kbt:practice/loot/begin
execute positioned 1000 128 1000 as @e[type=minecraft:area_effect_cloud,tag=bastion_chest,sort=nearest] at @s positioned ~ ~1 ~ run function bastionbuilder:internal/utils/chest_loot/update_chest_seed
execute if score #ranked_loot kbt.settings matches 1 run tag @e[type=minecraft:area_effect_cloud,tag=bastion_chest] add kbt.ranked_chest
scoreboard players operation #rank_type kbt.settings = #run_type kbt.settings
execute if score #ranked_loot kbt.settings matches 1 run function kbt:practice/ranked_loot/run
kill @e[type=minecraft:area_effect_cloud,tag=bastion_chest]
execute if score #gp_generation kbt.settings matches 1 run function kbt:practice/loot/end
