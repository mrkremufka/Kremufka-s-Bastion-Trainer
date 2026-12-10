data modify storage kbt:route_mobs apply_brain set from storage kbt:route_mobs current.data.Brain
execute if data storage kbt:route_mobs apply_brain.memories."minecraft:angry_at" if data storage kbt:route_mobs runner_uuid run data modify storage kbt:route_mobs apply_brain.memories."minecraft:angry_at".value set from storage kbt:route_mobs runner_uuid
data modify entity @s Brain set from storage kbt:route_mobs apply_brain
data remove storage kbt:route_mobs apply_brain
