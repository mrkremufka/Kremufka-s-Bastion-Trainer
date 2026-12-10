data remove storage kbt:route_mobs runner_uuid
execute if entity @s[type=minecraft:player] run data modify storage kbt:route_mobs runner_uuid set from entity @s UUID
execute unless data storage kbt:route_mobs runner_uuid if entity @a[tag=kbt.rp_runner,limit=1] run data modify storage kbt:route_mobs runner_uuid set from entity @a[tag=kbt.rp_runner,limit=1] UUID
execute unless data storage kbt:route_mobs runner_uuid if entity @a[tag=kbt.rp_owner,limit=1] run data modify storage kbt:route_mobs runner_uuid set from entity @a[tag=kbt.rp_owner,limit=1] UUID
