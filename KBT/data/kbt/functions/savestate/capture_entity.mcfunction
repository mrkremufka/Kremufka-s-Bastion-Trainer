data modify storage kbt:savestate entity set value {nbt:{Tags:[]},scores:{}}
data modify storage kbt:savestate entity.nbt set from entity @s
execute unless data storage kbt:savestate entity.nbt.Tags run data modify storage kbt:savestate entity.nbt.Tags set value []
execute store result storage kbt:savestate entity.index int 1 run scoreboard players get #ss_index kbt.settings
execute if entity @s[type=minecraft:armor_stand] run function kbt:savestate/capture_entity_scores
execute if entity @s[type=minecraft:piglin] if score @s kbt.origin matches 1..22 store result storage kbt:savestate entity.scores.kbt_origin int 1 run scoreboard players get @s kbt.origin
data modify storage kbt:savestate draft.entities append from storage kbt:savestate entity
data modify entity @s Tags set value []
data modify entity @s Tags append from storage kbt:savestate labels[0]
data remove storage kbt:savestate labels[0]
scoreboard players add #ss_index kbt.settings 1
data merge entity @s {NoAI:1b,NoGravity:1b,Invulnerable:1b}
execute if entity @s[type=minecraft:item] run tag @s add kbt.ss_frozen
execute if entity @s[type=minecraft:item] run scoreboard players set #ss_has_frozen kbt.settings 1
