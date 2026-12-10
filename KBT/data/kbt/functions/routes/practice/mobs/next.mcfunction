data modify storage kbt:route_mobs current set from storage kbt:route_mobs queue[0]
data remove storage kbt:route_mobs queue[0]
execute if data storage kbt:route_mobs current{type:"minecraft:piglin"} run summon minecraft:piglin 1000 129 1000 {Tags:["bastion_mob","kbt.rp_mob_new"],NoAI:1b,Silent:1b,PersistenceRequired:1b,CannotHunt:1b,IsImmuneToZombification:1b}
execute if data storage kbt:route_mobs current{type:"minecraft:hoglin"} run summon minecraft:hoglin 1000 129 1000 {Tags:["bastion_mob","kbt.rp_mob_new"],NoAI:1b,Silent:1b,PersistenceRequired:1b,CannotBeHunted:1b,IsImmuneToZombification:1b,DeathLootTable:"minecraft:empty"}
execute if data storage kbt:route_mobs current{type:"minecraft:magma_cube"} if data storage kbt:route_mobs current.data{Size:0} run summon minecraft:magma_cube 1000 129 1000 {Tags:["bastion_mob","kbt.rp_mob_new"],Size:0,NoAI:1b,Silent:1b,PersistenceRequired:1b}
execute if data storage kbt:route_mobs current{type:"minecraft:magma_cube"} if data storage kbt:route_mobs current.data{Size:1} run summon minecraft:magma_cube 1000 129 1000 {Tags:["bastion_mob","kbt.rp_mob_new"],Size:1,NoAI:1b,Silent:1b,PersistenceRequired:1b}
execute if data storage kbt:route_mobs current{type:"minecraft:magma_cube"} if data storage kbt:route_mobs current.data{Size:2} run summon minecraft:magma_cube 1000 129 1000 {Tags:["bastion_mob","kbt.rp_mob_new"],Size:2,NoAI:1b,Silent:1b,PersistenceRequired:1b}
execute if data storage kbt:route_mobs current{type:"minecraft:magma_cube"} unless entity @e[tag=kbt.rp_mob_new] run summon minecraft:magma_cube 1000 129 1000 {Tags:["bastion_mob","kbt.rp_mob_new"],Size:3,NoAI:1b,Silent:1b,PersistenceRequired:1b}
execute as @e[tag=kbt.rp_mob_new,limit=1] run function kbt:routes/practice/mobs/apply
tag @e[tag=kbt.rp_mob_new] remove kbt.rp_mob_new
execute if data storage kbt:route_mobs queue[0] run function kbt:routes/practice/mobs/next
