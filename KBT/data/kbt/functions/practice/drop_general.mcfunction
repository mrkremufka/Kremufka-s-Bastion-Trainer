scoreboard players set #gp_restart kbt.settings 0
execute if score @s kbt.run matches 1..2 if entity @s[predicate=kbt:in_nether,scores={kbt.hp=1..}] unless score #reverse_pickaxe kbt.settings matches 1 if predicate kbt:is_sneaking run scoreboard players set #gp_restart kbt.settings 1
execute if score @s kbt.run matches 1..2 if entity @s[predicate=kbt:in_nether,scores={kbt.hp=1..}] if score #reverse_pickaxe kbt.settings matches 1 unless predicate kbt:is_sneaking run scoreboard players set #gp_restart kbt.settings 1
function kbt:practice/clear_drops
execute if score #gp_restart kbt.settings matches 0 run function kbt:practice/reset
execute if score #gp_restart kbt.settings matches 1 run function kbt:practice/restart
