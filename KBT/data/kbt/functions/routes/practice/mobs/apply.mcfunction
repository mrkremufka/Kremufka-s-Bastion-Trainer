execute if entity @s[type=minecraft:magma_cube] if data storage kbt:route_mobs current.data.Size run data modify entity @s Size set from storage kbt:route_mobs current.data.Size
execute if entity @s[type=minecraft:piglin] if data storage kbt:route_mobs current.origin store result score @s kbt.origin run data get storage kbt:route_mobs current.origin
execute if data storage kbt:route_mobs current.data.Health run data modify entity @s Health set from storage kbt:route_mobs current.data.Health
data modify entity @s HandItems set from storage kbt:route_mobs current.data.HandItems
data modify entity @s ArmorItems set from storage kbt:route_mobs current.data.ArmorItems
data modify entity @s IsBaby set from storage kbt:route_mobs current.data.IsBaby
data modify entity @s CanPickUpLoot set from storage kbt:route_mobs current.data.CanPickUpLoot
data modify entity @s CustomName set from storage kbt:route_mobs current.data.CustomName
data modify entity @s CustomNameVisible set from storage kbt:route_mobs current.data.CustomNameVisible
data modify entity @s Rotation set from storage kbt:route_mobs current.data.Rotation
data modify entity @s Pos set from storage kbt:route_mobs current.data.Pos
execute if entity @s[type=minecraft:piglin] if data storage kbt:route_mobs current.data.Brain run function kbt:routes/practice/mobs/apply_brain
