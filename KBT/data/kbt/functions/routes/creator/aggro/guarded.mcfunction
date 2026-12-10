scoreboard players set #rc_aggro_spread kbt.settings 0
data modify storage kbt:route_mobs aggro_uuid set from entity @s UUID
data modify storage kbt:route_mobs aggro_mem set value {value:[I;0,0,0,0],ttl:600L}
data modify storage kbt:route_mobs aggro_mem.value set from storage kbt:route_mobs aggro_uuid
execute as @e[type=minecraft:piglin,tag=bastion_mob,nbt=!{IsBaby:1b},distance=..16] if entity @s[x=936,y=128,z=936,dx=127,dy=127,dz=127] at @s run function kbt:routes/creator/aggro/anger_one
data remove storage kbt:route_mobs aggro_uuid
data remove storage kbt:route_mobs aggro_mem
execute if score #rc_aggro_spread kbt.settings matches 1.. run function kbt:routes/creator/aggro/sync_draft
execute if score #rc_aggro_spread kbt.settings matches 1.. run playsound minecraft:entity.piglin.angry master @s ~ ~ ~ 0.8 1.0
execute if score #rc_aggro_spread kbt.settings matches 1.. run title @s actionbar [{"text":"Aggroed ","color":"red"},{"score":{"name":"#rc_aggro_spread","objective":"kbt.settings"},"color":"gold"},{"text":" nearby piglin(s)","color":"red"},{"text":" | ","color":"gray"},{"score":{"name":"#rc_aggro_total","objective":"kbt.settings"},"color":"red"},{"text":" angry","color":"gray"}]
