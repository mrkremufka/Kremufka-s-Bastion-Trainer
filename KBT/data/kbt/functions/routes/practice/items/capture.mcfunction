data modify storage kbt:route_items captured set value []
execute as @e[type=minecraft:item,x=936,y=128,z=936,dx=127,dy=127,dz=127,nbt=!{Item:{tag:{kbtRouteWand:1b}}},nbt=!{Item:{tag:{kbtRouteControl:1}}},nbt=!{Item:{tag:{kbtRouteControl:2}}},nbt=!{Item:{tag:{kbtRouteControl:3}}}] run function kbt:routes/practice/items/capture_one
