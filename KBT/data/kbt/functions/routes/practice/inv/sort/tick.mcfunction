execute if score @s kbt.run matches 1.. run scoreboard players set @s kbt.ri_sort 0
execute if score @s kbt.ri_sort matches 1 if score @s kbt.hp matches 0 run function kbt:routes/practice/inv/sort/cancel_silent
execute if score @s kbt.ri_sort matches 1 unless entity @s[predicate=kbt:in_nether] run function kbt:routes/practice/inv/sort/cancel_silent
execute if score @s kbt.ri_sort matches 1 if score @s kbt.creator matches 1 run function kbt:routes/practice/inv/sort/cancel_silent
execute if score @s kbt.ri_sort matches 1 if score @s kbt.edit matches 1..3 run function kbt:routes/practice/inv/sort/cancel_silent
execute if score @s kbt.ri_sort matches 1 unless entity @s[gamemode=adventure] run gamemode adventure @s
execute if score @s kbt.ri_sort matches 1 run effect give @s minecraft:saturation 1 0 true
execute if score @s kbt.ri_sort matches 1 as @e[type=minecraft:item,distance=..8] run data merge entity @s {PickupDelay:0s}
execute if score @s kbt.ri_sort matches 1 as @e[type=minecraft:item,distance=..8] run tp @s @p[scores={kbt.ri_sort=1},distance=..8]
execute if score @s kbt.ri_sort matches 1 if score #kbt_tick20 kbt.settings matches 0 run title @s actionbar {"text":"Sorting Route Hotbar - rearrange items then click [Save Hotbar] in chat","color":"aqua"}
