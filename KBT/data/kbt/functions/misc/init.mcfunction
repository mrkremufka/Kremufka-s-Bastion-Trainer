# Shared selection for Chest Practice, Backup Gold Practice and Failed Scenario.
# Bastion IDs: 0 = Bridge, 1 = Treasure, 2 = Housing, 3 = Stables.
scoreboard objectives add kbt.gb_pick trigger
scoreboard objectives add kbt.gb_bastion dummy
scoreboard objectives add kbt.gb_mode dummy
scoreboard objectives add kbt.gb_picked minecraft.picked_up:minecraft.gold_block
execute unless score #misc_bastion kbt.settings matches 0..3 run scoreboard players set #misc_bastion kbt.settings 0
execute store result storage kbt:misc bastion int 1 run scoreboard players get #misc_bastion kbt.settings
function kbt:misc/selector/create
execute unless score #gb_mode kbt.settings matches 0..1 run scoreboard players set #gb_mode kbt.settings 0
execute if score #gb_mode kbt.settings matches 0 run data modify storage kbt:misc gold_mode set value "learning"
execute if score #gb_mode kbt.settings matches 1 run data modify storage kbt:misc gold_mode set value "practice"
schedule function kbt:misc/gold/buttons/create 2t replace
