# Each selection must have its own archived backups.
scoreboard players set #gb_available kbt.settings 0
execute if score #misc_bastion kbt.settings matches 0 if data storage kbt:gold_backups bridge[3] run scoreboard players set #gb_available kbt.settings 1
execute if score #misc_bastion kbt.settings matches 2 if data storage kbt:gold_backups housing[2] run scoreboard players set #gb_available kbt.settings 1
execute if score #misc_bastion kbt.settings matches 1 if data storage kbt:gold_backups treasure[1] run scoreboard players set #gb_available kbt.settings 1
execute if score #misc_bastion kbt.settings matches 3 if data storage kbt:gold_backups stables[0] run scoreboard players set #gb_available kbt.settings 1
execute unless score #gb_available kbt.settings matches 1 run tellraw @s {"text":"No gold backups saved for the selected bastion yet.","color":"yellow"}
execute if score #gb_available kbt.settings matches 1 if score #gb_mode kbt.settings matches 0 run function kbt:misc/gold/menu
execute if score #gb_available kbt.settings matches 1 if score #gb_mode kbt.settings matches 1 run function kbt:misc/gold/start_practice
