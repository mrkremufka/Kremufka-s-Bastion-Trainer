function kbt:routes/creator/history/push
execute in minecraft:the_nether run function kbt:routes/practice/mobs/capture
execute if data storage kbt:route_mobs captured[0] run data modify storage kbt:routes draft.mobs set from storage kbt:route_mobs captured
data modify storage kbt:routes draft.ready set value 0b
scoreboard players set #rc_aggro_total kbt.settings 0
execute in minecraft:the_nether as @e[type=minecraft:piglin,tag=bastion_mob,x=936,y=128,z=936,dx=127,dy=127,dz=127,nbt={Brain:{memories:{"minecraft:angry_at":{}}}}] run scoreboard players add #rc_aggro_total kbt.settings 1
