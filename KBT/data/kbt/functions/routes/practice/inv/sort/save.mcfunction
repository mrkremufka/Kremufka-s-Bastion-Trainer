execute unless score @s kbt.ri_sort matches 1 run tellraw @s {"text":"Not sorting a route hotbar","color":"yellow"}
execute if score @s kbt.ri_sort matches 1 run function kbt:routes/practice/inv/sort/save_active
