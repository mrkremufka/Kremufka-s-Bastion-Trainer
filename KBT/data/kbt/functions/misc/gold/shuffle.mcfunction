# Entity random selection supplies a permutation without replacement in Minecraft 1.16.
kill @e[type=minecraft:armor_stand,tag=kbt.gb_shuffle]
summon minecraft:armor_stand ~ ~ ~ {Tags:["kbt.gb_shuffle","kbt.gb_one"],Invisible:1b,Marker:1b,NoGravity:1b}
summon minecraft:armor_stand ~ ~ ~ {Tags:["kbt.gb_shuffle","kbt.gb_two"],Invisible:1b,Marker:1b,NoGravity:1b}
summon minecraft:armor_stand ~ ~ ~ {Tags:["kbt.gb_shuffle","kbt.gb_three"],Invisible:1b,Marker:1b,NoGravity:1b}
summon minecraft:armor_stand ~ ~ ~ {Tags:["kbt.gb_shuffle","kbt.gb_four"],Invisible:1b,Marker:1b,NoGravity:1b}
scoreboard players set @e[tag=kbt.gb_shuffle,tag=kbt.gb_one] kbt.settings 2000001
scoreboard players set @e[tag=kbt.gb_shuffle,tag=kbt.gb_two] kbt.settings 2000002
scoreboard players set @e[tag=kbt.gb_shuffle,tag=kbt.gb_three] kbt.settings 2000003
scoreboard players set @e[tag=kbt.gb_shuffle,tag=kbt.gb_four] kbt.settings 2000004
execute if score @s kbt.gb_bastion matches 2 run scoreboard players set @e[tag=kbt.gb_shuffle,tag=kbt.gb_one] kbt.settings 2000005
execute if score @s kbt.gb_bastion matches 2 run scoreboard players set @e[tag=kbt.gb_shuffle,tag=kbt.gb_two] kbt.settings 2000006
execute if score @s kbt.gb_bastion matches 2 run scoreboard players set @e[tag=kbt.gb_shuffle,tag=kbt.gb_three] kbt.settings 2000007
execute if score @s kbt.gb_bastion matches 2 run tag @e[tag=kbt.gb_shuffle,tag=kbt.gb_four] remove kbt.gb_shuffle
execute if score @s kbt.gb_bastion matches 2 run kill @e[tag=kbt.gb_four]
execute if score @s kbt.gb_bastion matches 1 run scoreboard players set @e[tag=kbt.gb_shuffle,tag=kbt.gb_one] kbt.settings 2000008
execute if score @s kbt.gb_bastion matches 1 run scoreboard players set @e[tag=kbt.gb_shuffle,tag=kbt.gb_two] kbt.settings 2000009
execute if score @s kbt.gb_bastion matches 3 run scoreboard players set @e[tag=kbt.gb_shuffle,tag=kbt.gb_one] kbt.settings 2000010
execute if score @s kbt.gb_bastion matches 1 run tag @e[tag=kbt.gb_shuffle,tag=kbt.gb_three] remove kbt.gb_shuffle
execute if score @s kbt.gb_bastion matches 1 run tag @e[tag=kbt.gb_shuffle,tag=kbt.gb_four] remove kbt.gb_shuffle
execute if score @s kbt.gb_bastion matches 3 run tag @e[tag=kbt.gb_shuffle,tag=kbt.gb_two] remove kbt.gb_shuffle
execute if score @s kbt.gb_bastion matches 3 run tag @e[tag=kbt.gb_shuffle,tag=kbt.gb_three] remove kbt.gb_shuffle
execute if score @s kbt.gb_bastion matches 3 run tag @e[tag=kbt.gb_shuffle,tag=kbt.gb_four] remove kbt.gb_shuffle
kill @e[type=minecraft:armor_stand,tag=kbt.gb_three,tag=!kbt.gb_shuffle]
kill @e[type=minecraft:armor_stand,tag=kbt.gb_four,tag=!kbt.gb_shuffle]
kill @e[type=minecraft:armor_stand,tag=kbt.gb_two,tag=!kbt.gb_shuffle]
execute as @e[type=minecraft:armor_stand,tag=kbt.gb_shuffle,sort=random,limit=1] run function kbt:misc/gold/shuffle_take
execute as @e[type=minecraft:armor_stand,tag=kbt.gb_shuffle,sort=random,limit=1] run function kbt:misc/gold/shuffle_take
execute as @e[type=minecraft:armor_stand,tag=kbt.gb_shuffle,sort=random,limit=1] run function kbt:misc/gold/shuffle_take
execute as @e[type=minecraft:armor_stand,tag=kbt.gb_shuffle,sort=random,limit=1] run function kbt:misc/gold/shuffle_take
