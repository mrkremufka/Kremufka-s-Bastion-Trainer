execute if score @s kbt.ri_sort matches 1 run tellraw @s {"text":"Cancelled hotbar sort.","color":"gray"}
execute if score @s kbt.ri_sort matches 1 run function kbt:routes/practice/inv/sort/cancel_silent
