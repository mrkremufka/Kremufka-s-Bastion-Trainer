data modify storage kbt:route_items current set value {Pos:[0.0d,0.0d,0.0d],Motion:[0.0d,0.0d,0.0d],PickupDelay:0s,Age:0s}
data modify storage kbt:route_items current.Pos set from entity @s Pos
data modify storage kbt:route_items current.Item set from entity @s Item
execute unless entity @s[tag=kbt.rp_saved_item] unless entity @s[tag=kbt.rp_start_item] run data modify storage kbt:route_items current.Motion set from entity @s Motion
execute unless entity @s[tag=kbt.rp_saved_item] unless entity @s[tag=kbt.rp_start_item] run data modify storage kbt:route_items current.PickupDelay set from entity @s PickupDelay
execute unless entity @s[tag=kbt.rp_saved_item] unless entity @s[tag=kbt.rp_start_item] run data modify storage kbt:route_items current.Age set from entity @s Age
data modify storage kbt:route_items captured append from storage kbt:route_items current
