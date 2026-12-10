scoreboard players set @s kbt.rc_menu 0
scoreboard players set #rc_aggro_hit kbt.settings 0
execute in minecraft:the_nether as @e[type=minecraft:piglin,tag=bastion_mob,x=936,y=128,z=936,dx=127,dy=127,dz=127,nbt={Brain:{memories:{"minecraft:angry_at":{}}}}] at @s run function kbt:routes/creator/aggro/calm_one
execute in minecraft:the_nether as @e[type=minecraft:piglin,tag=bastion_mob,x=936,y=128,z=936,dx=127,dy=127,dz=127] run data remove entity @s Brain.memories."minecraft:admiring_disabled"
execute in minecraft:the_nether as @e[type=minecraft:piglin,tag=bastion_mob,x=936,y=128,z=936,dx=127,dy=127,dz=127] run data remove entity @s Brain.memories."minecraft:universal_anger"
execute if score #rc_aggro_hit kbt.settings matches 1.. run function kbt:routes/creator/aggro/sync_draft
execute if score #rc_aggro_hit kbt.settings matches 1.. run tellraw @s [{"text":"Cleared aggro from ","color":"green"},{"score":{"name":"#rc_aggro_hit","objective":"kbt.settings"},"color":"gold"},{"text":" piglin(s)","color":"green"}]
execute if score #rc_aggro_hit kbt.settings matches 0 run tellraw @s {"text":"No angry piglins in the arena","color":"gray"}
scoreboard players enable @s kbt.rc_menu
