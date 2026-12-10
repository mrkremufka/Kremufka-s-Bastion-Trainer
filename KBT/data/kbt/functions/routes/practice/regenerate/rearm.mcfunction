scoreboard players set @s kbt.run 2
execute in minecraft:the_nether as @e[tag=bastion_mob,type=!minecraft:player,x=936,y=128,z=936,dx=127,dy=127,dz=127] run data merge entity @s {NoAI:0b,Silent:0b}
execute if data storage kbt:route_practice route.start_items[0] in minecraft:the_nether run function kbt:routes/practice/items/release
function kbt:routes/timer/hud
