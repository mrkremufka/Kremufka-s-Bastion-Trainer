scoreboard players set #ri_begin_ok kbt.settings 1
execute if score @s kbt.ri_sort matches 1 run scoreboard players set #ri_begin_ok kbt.settings 0
execute if score @s kbt.ri_sort matches 1 run function kbt:routes/practice/inv/sort/prompt
execute if score #ri_begin_ok kbt.settings matches 1 if score @s kbt.creator matches 1 run tellraw @s {"text":"Exit Route Creator before sorting a route hotbar","color":"yellow"}
execute if score #ri_begin_ok kbt.settings matches 1 if score @s kbt.creator matches 1 run scoreboard players set #ri_begin_ok kbt.settings 0
execute if score #ri_begin_ok kbt.settings matches 1 if score @s kbt.edit matches 1..3 run tellraw @s {"text":"Finish editing your loadout before sorting a route hotbar","color":"yellow"}
execute if score #ri_begin_ok kbt.settings matches 1 if score @s kbt.edit matches 1..3 run scoreboard players set #ri_begin_ok kbt.settings 0
execute if score #ri_begin_ok kbt.settings matches 1 if score #rp_job kbt.settings matches 1.. run tellraw @s {"text":"Wait for the current route load to finish","color":"yellow"}
execute if score #ri_begin_ok kbt.settings matches 1 if score #rp_job kbt.settings matches 1.. run scoreboard players set #ri_begin_ok kbt.settings 0
execute if score #ri_begin_ok kbt.settings matches 1 if entity @a[scores={kbt.ri_sort=1}] run tellraw @s {"text":"Another player is currently sorting a route hotbar","color":"yellow"}
execute if score #ri_begin_ok kbt.settings matches 1 if entity @a[scores={kbt.ri_sort=1}] run scoreboard players set #ri_begin_ok kbt.settings 0
execute if score #ri_begin_ok kbt.settings matches 1 run function kbt:routes/practice/inv/sort/begin_active
