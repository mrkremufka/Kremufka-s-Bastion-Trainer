scoreboard players add #rc_aggro_hit kbt.settings 1
data modify entity @s Health set value 16.0f
data remove entity @s Brain.memories."minecraft:angry_at"
data remove entity @s Brain.memories."minecraft:admiring_disabled"
data remove entity @s Brain.memories."minecraft:universal_anger"
particle minecraft:happy_villager ~ ~1.8 ~ 0.3 0.3 0.3 0 4
