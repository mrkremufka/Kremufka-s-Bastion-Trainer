effect clear @s minecraft:hunger
effect clear @s minecraft:saturation
tag @s remove kbt.sat_pending
tag @s remove kbt.sat_current
scoreboard players operation #sat_player_id kbt.settings = @s kbt.sat_id
execute in minecraft:the_nether as @e[type=minecraft:armor_stand,tag=kbt.sat_anchor] if score @s kbt.sat_id = #sat_player_id kbt.settings run kill @s
title @s actionbar {"text":""}
