execute in minecraft:the_nether run kill @e[type=minecraft:armor_stand,tag=kbt.rp_compass]
execute as @e[type=minecraft:armor_stand,tag=kbt.rp_snapshot] at @s run forceload remove ~ ~ ~127 ~127
kill @e[type=minecraft:armor_stand,tag=kbt.rp_snapshot]
execute as @e[type=minecraft:armor_stand,tag=kbt.rp_marker] run data modify entity @s ArmorItems set value [{},{},{},{}]
kill @e[type=minecraft:armor_stand,tag=kbt.rp_marker]
kill @e[type=minecraft:armor_stand,tag=kbt.rp_spawn_origin]
kill @e[type=minecraft:item,tag=kbt.rp_start_item,x=936,y=128,z=936,dx=127,dy=127,dz=127]
data remove storage kbt:route_practice rampart_mobs
tag @e[type=minecraft:item,tag=kbt.rp_gold_live] remove kbt.rp_gold_live
tag @e[type=minecraft:item,tag=kbt.rp_gold_used] remove kbt.rp_gold_used
data remove storage kbt:route_practice gold_runner
data remove storage kbt:route_practice gold_thrower
