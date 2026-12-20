# One title, four labels and three hitboxes per bastion. Repair missing or duplicate UI.
execute store result score #misc_titles kbt.settings if entity @e[type=minecraft:armor_stand,tag=kbt.misc_selector,tag=kbt.misc_selector_title]
execute store result score #misc_labels kbt.settings if entity @e[type=minecraft:armor_stand,tag=kbt.misc_selector,tag=kbt.misc_bastion_text]
execute store result score #misc_hitboxes kbt.settings if entity @e[type=minecraft:pufferfish,tag=kbt.misc_selector,tag=kbt.misc_bastion_hitbox]
scoreboard players set #misc_repair kbt.settings 0
execute unless score #misc_titles kbt.settings matches 1 run scoreboard players set #misc_repair kbt.settings 1
execute unless score #misc_labels kbt.settings matches 4 run scoreboard players set #misc_repair kbt.settings 1
execute unless score #misc_hitboxes kbt.settings matches 12 run scoreboard players set #misc_repair kbt.settings 1
execute if score #misc_repair kbt.settings matches 1 run function kbt:misc/selector/create_at
