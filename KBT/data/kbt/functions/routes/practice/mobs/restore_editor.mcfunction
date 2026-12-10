kill @e[tag=bastion_mob,type=!minecraft:player,x=936,y=128,z=936,dx=127,dy=127,dz=127]
data modify storage kbt:route_mobs queue set value []
execute if data storage kbt:route_practice route.mobs run data modify storage kbt:route_mobs queue set from storage kbt:route_practice route.mobs
function kbt:routes/practice/mobs/set_runner
execute if data storage kbt:route_mobs queue[0] run function kbt:routes/practice/mobs/next
data remove storage kbt:route_mobs runner_uuid
