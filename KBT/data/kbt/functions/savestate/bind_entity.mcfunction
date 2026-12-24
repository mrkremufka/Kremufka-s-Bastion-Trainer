data merge entity @s {Motion:[0.0d,0.0d,0.0d],NoAI:1b,NoGravity:1b,Invulnerable:1b}
data modify entity @s Pos set from storage kbt:savestate entity.nbt.Pos
data modify entity @s Rotation set from storage kbt:savestate entity.nbt.Rotation
execute if data storage kbt:savestate entity.nbt.Age run data modify entity @s Age set from storage kbt:savestate entity.nbt.Age
execute if entity @s[type=minecraft:item] run data modify entity @s PickupDelay set from storage kbt:savestate entity.nbt.PickupDelay
execute if entity @s[type=minecraft:tnt] run data modify entity @s Fuse set from storage kbt:savestate entity.nbt.Fuse
execute if entity @s[type=minecraft:falling_block] run data modify entity @s Time set from storage kbt:savestate entity.nbt.Time
execute if data storage kbt:savestate entity.nbt.PortalCooldown run data modify entity @s PortalCooldown set from storage kbt:savestate entity.nbt.PortalCooldown
execute if data storage kbt:savestate entity.nbt.Fire run data modify entity @s Fire set from storage kbt:savestate entity.nbt.Fire
execute if data storage kbt:savestate entity.nbt.PersistenceRequired run data modify entity @s PersistenceRequired set from storage kbt:savestate entity.nbt.PersistenceRequired
execute if data storage kbt:savestate entity.nbt.ActiveEffects run data modify entity @s ActiveEffects set from storage kbt:savestate entity.nbt.ActiveEffects
tag @s add kbt.ss_frozen
scoreboard players set #ss_has_frozen kbt.settings 1
execute if data storage kbt:savestate entity.nbt{NoGravity:1b} run tag @s add kbt.ss_gravity
execute if data storage kbt:savestate entity.nbt{Invulnerable:1b} run tag @s add kbt.ss_invulnerable
execute if entity @s[type=minecraft:armor_stand] run function kbt:savestate/bind_entity_scores
execute if entity @s[type=minecraft:piglin] if data storage kbt:savestate entity.scores.kbt_origin store result score @s kbt.origin run data get storage kbt:savestate entity.scores.kbt_origin
