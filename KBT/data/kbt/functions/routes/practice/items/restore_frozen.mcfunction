kill @e[type=minecraft:item,tag=kbt.rp_start_item,x=936,y=128,z=936,dx=127,dy=127,dz=127]
kill @e[type=minecraft:item,tag=kbt.rp_saved_item,x=936,y=128,z=936,dx=127,dy=127,dz=127]
data modify storage kbt:route_items queue set value []
execute if data storage kbt:route_practice route.start_items[0] run data modify storage kbt:route_items queue set from storage kbt:route_practice route.start_items
scoreboard players set #ri_spawn_mode kbt.settings 0
execute if data storage kbt:route_items queue[0] run function kbt:routes/practice/items/next
