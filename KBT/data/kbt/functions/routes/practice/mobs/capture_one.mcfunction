data modify storage kbt:route_mobs current set value {type:"minecraft:piglin",data:{}}
execute if entity @s[type=minecraft:piglin] if score @s kbt.origin matches 1..22 store result storage kbt:route_mobs current.origin int 1 run scoreboard players get @s kbt.origin
execute if entity @s[type=minecraft:hoglin] run data modify storage kbt:route_mobs current.type set value "minecraft:hoglin"
execute if entity @s[type=minecraft:magma_cube] run data modify storage kbt:route_mobs current.type set value "minecraft:magma_cube"
data modify storage kbt:route_mobs current.data.Pos set from entity @s Pos
data modify storage kbt:route_mobs current.data.Rotation set from entity @s Rotation
data modify storage kbt:route_mobs current.data.Health set from entity @s Health
execute if entity @s[type=minecraft:magma_cube] run data modify storage kbt:route_mobs current.data.Size set from entity @s Size
data modify storage kbt:route_mobs current.data.HandItems set from entity @s HandItems
data modify storage kbt:route_mobs current.data.ArmorItems set from entity @s ArmorItems
data modify storage kbt:route_mobs current.data.IsBaby set from entity @s IsBaby
data modify storage kbt:route_mobs current.data.CanPickUpLoot set from entity @s CanPickUpLoot
data modify storage kbt:route_mobs current.data.CustomName set from entity @s CustomName
data modify storage kbt:route_mobs current.data.CustomNameVisible set from entity @s CustomNameVisible
execute if entity @s[type=minecraft:piglin] if data entity @s Brain.memories."minecraft:angry_at" run data modify storage kbt:route_mobs current.data.Brain set from entity @s Brain
execute if entity @s[type=minecraft:piglin] unless data storage kbt:route_mobs current.data.Brain if data entity @s Brain.memories."minecraft:admiring_disabled" run data modify storage kbt:route_mobs current.data.Brain set from entity @s Brain
execute if entity @s[type=minecraft:piglin] unless data storage kbt:route_mobs current.data.Brain if data entity @s Brain.memories."minecraft:admiring_item" run data modify storage kbt:route_mobs current.data.Brain set from entity @s Brain
execute if entity @s[type=minecraft:piglin] unless data storage kbt:route_mobs current.data.Brain if data entity @s Brain.memories."minecraft:universal_anger" run data modify storage kbt:route_mobs current.data.Brain set from entity @s Brain
data modify storage kbt:route_mobs captured append from storage kbt:route_mobs current
