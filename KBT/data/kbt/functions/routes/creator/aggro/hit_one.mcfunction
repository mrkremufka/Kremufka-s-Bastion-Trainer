scoreboard players add #rc_aggro_hit kbt.settings 1
data modify entity @s Health set value 16.0f
execute unless entity @s[nbt={IsBaby:1b}] run data modify entity @s Brain.memories."minecraft:admiring_disabled" set value {value:1b,ttl:400L}
execute as @e[type=minecraft:piglin,tag=bastion_mob,nbt=!{IsBaby:1b},distance=..16] if entity @s[x=936,y=128,z=936,dx=127,dy=127,dz=127] at @s run function kbt:routes/creator/aggro/anger_one
