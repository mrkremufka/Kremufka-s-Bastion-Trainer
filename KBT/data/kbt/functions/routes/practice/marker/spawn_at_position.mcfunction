data modify entity @s Pos set from storage kbt:route_practice world_pos
# Recorded backups can come from different seeds. Materialize every target in
# this one practice arena before watchers arm; never require a missing block.
execute if data storage kbt:route_practice route{practice_all:1b} if data storage kbt:route_practice element{type:4,initial_block:"minecraft:gold_block"} at @s run setblock ~ ~ ~ minecraft:gold_block
execute at @s run summon minecraft:armor_stand ~ ~ ~ {Tags:["kbt.rp_marker","kbt.rp_new"],Invisible:1b,Marker:1b,NoGravity:1b,Invulnerable:1b,Silent:1b,ArmorItems:[{id:"minecraft:paper",Count:1b,tag:{}},{},{},{}]}
execute at @s run execute as @e[type=minecraft:armor_stand,tag=kbt.rp_new,limit=1] run function kbt:routes/practice/marker/spawn_entity
kill @s
