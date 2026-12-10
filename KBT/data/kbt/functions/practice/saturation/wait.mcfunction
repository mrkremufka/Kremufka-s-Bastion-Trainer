scoreboard players operation #sat_player_id kbt.settings = @s kbt.sat_id
tag @s add kbt.sat_current
execute in minecraft:the_nether as @e[type=minecraft:armor_stand,tag=kbt.sat_anchor] if score @s kbt.sat_id = #sat_player_id kbt.settings at @s run tp @a[tag=kbt.sat_current,limit=1] ~ ~ ~
tag @s remove kbt.sat_current
function kbt:practice/saturation/read
execute if score #sat_ready kbt.settings matches 1 run function kbt:practice/saturation/ready
execute if entity @s[tag=kbt.sat_pending] run function kbt:practice/saturation/apply
execute if entity @s[tag=kbt.sat_pending] run title @s actionbar [{"text":"Preparing saturation: ","color":"yellow"},{"score":{"name":"@s","objective":"kbt.saturation"}}]
