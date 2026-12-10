data modify storage kbt:route_items current set from storage kbt:route_items queue[0]
data remove storage kbt:route_items queue[0]
execute if score #ri_spawn_mode kbt.settings matches 0 run summon minecraft:item 1000 250 1000 {Tags:["kbt.rp_start_item","kbt.rp_item_new"],NoGravity:1b,Invulnerable:1b,Health:5s,Fire:-1s,Age:-32768s,PickupDelay:32767s,Item:{id:"minecraft:stone",Count:1b}}
execute if score #ri_spawn_mode kbt.settings matches 1 run summon minecraft:item 1000 250 1000 {Tags:["kbt.rp_saved_item","kbt.rp_item_new"],NoGravity:1b,Invulnerable:1b,Health:5s,Fire:-1s,Age:-32768s,PickupDelay:32767s,Item:{id:"minecraft:stone",Count:1b}}
execute if score #ri_spawn_mode kbt.settings matches 2 run summon minecraft:item 1000 250 1000 {Tags:["kbt.rp_item_new"],Health:5s,Fire:-1s,Item:{id:"minecraft:stone",Count:1b}}
execute as @e[type=minecraft:item,tag=kbt.rp_item_new,limit=1] run function kbt:routes/practice/items/apply
tag @e[type=minecraft:item,tag=kbt.rp_item_new] remove kbt.rp_item_new
execute if data storage kbt:route_items queue[0] run function kbt:routes/practice/items/next
