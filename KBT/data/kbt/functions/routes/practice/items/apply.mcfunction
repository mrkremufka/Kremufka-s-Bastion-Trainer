data modify entity @s Item set from storage kbt:route_items current.Item
data modify entity @s Pos set from storage kbt:route_items current.Pos
execute if score #ri_spawn_mode kbt.settings matches 2 if data storage kbt:route_items current.Motion run data modify entity @s Motion set from storage kbt:route_items current.Motion
execute if score #ri_spawn_mode kbt.settings matches 2 if data storage kbt:route_items current.PickupDelay run data modify entity @s PickupDelay set from storage kbt:route_items current.PickupDelay
execute if score #ri_spawn_mode kbt.settings matches 2 if data storage kbt:route_items current.Age run data modify entity @s Age set from storage kbt:route_items current.Age
