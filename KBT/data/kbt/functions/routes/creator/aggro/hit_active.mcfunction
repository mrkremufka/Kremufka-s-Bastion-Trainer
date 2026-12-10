scoreboard players set #rc_aggro_hit kbt.settings 0
scoreboard players set #rc_aggro_spread kbt.settings 0
data modify storage kbt:route_mobs aggro_uuid set from entity @s UUID
data modify storage kbt:route_mobs aggro_mem set value {value:[I;0,0,0,0],ttl:600L}
data modify storage kbt:route_mobs aggro_mem.value set from storage kbt:route_mobs aggro_uuid
execute if predicate kbt:is_sneaking as @e[type=minecraft:piglin,tag=bastion_mob,x=936,y=128,z=936,dx=127,dy=127,dz=127,nbt={HurtTime:10s}] at @s run function kbt:routes/creator/aggro/calm_one
execute unless predicate kbt:is_sneaking as @e[type=minecraft:piglin,tag=bastion_mob,x=936,y=128,z=936,dx=127,dy=127,dz=127,nbt={HurtTime:10s}] at @s run function kbt:routes/creator/aggro/hit_one
data remove storage kbt:route_mobs aggro_uuid
data remove storage kbt:route_mobs aggro_mem
execute if score #rc_aggro_hit kbt.settings matches 1.. run function kbt:routes/creator/aggro/sync_draft
execute if score #rc_aggro_hit kbt.settings matches 1.. if predicate kbt:is_sneaking run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 0.5 1.4
execute if score #rc_aggro_hit kbt.settings matches 1.. if predicate kbt:is_sneaking run title @s actionbar [{"text":"Piglin calmed","color":"green"},{"text":" | ","color":"gray"},{"score":{"name":"#rc_aggro_total","objective":"kbt.settings"},"color":"red"},{"text":" angry","color":"gray"}]
execute if score #rc_aggro_hit kbt.settings matches 1.. unless predicate kbt:is_sneaking run playsound minecraft:entity.piglin.angry master @s ~ ~ ~ 0.8 1.0
execute if score #rc_aggro_hit kbt.settings matches 1.. unless predicate kbt:is_sneaking run title @s actionbar [{"text":"Piglin aggroed (","color":"red"},{"score":{"name":"#rc_aggro_spread","objective":"kbt.settings"},"color":"gold"},{"text":" in 16b)","color":"red"},{"text":" | ","color":"gray"},{"score":{"name":"#rc_aggro_total","objective":"kbt.settings"},"color":"red"},{"text":" angry","color":"gray"}]
