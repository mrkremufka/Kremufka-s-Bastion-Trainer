scoreboard objectives add kbt.ri_sort dummy
scoreboard objectives add kbt.rc_invedit dummy
execute in minecraft:the_nether run forceload add 1004 -1007
execute as @a[scores={kbt.ri_sort=1}] run function kbt:routes/practice/inv/sort/cancel_silent
scoreboard players set @a[scores={kbt.rc_invedit=1}] kbt.rc_invedit 0
execute unless data storage kbt:route_inv overrides run data modify storage kbt:route_inv overrides set value []
