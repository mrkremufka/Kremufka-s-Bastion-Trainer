scoreboard players set #gb_pick_ok kbt.settings 1
execute unless entity @s[tag=kbt.gb_menu,predicate=kbt:in_nether] run scoreboard players set #gb_pick_ok kbt.settings 0
execute unless score @s kbt.gb_bastion = #misc_bastion kbt.settings run scoreboard players set #gb_pick_ok kbt.settings 0
execute unless score @s kbt.gb_mode = #gb_mode kbt.settings run scoreboard players set #gb_pick_ok kbt.settings 0
execute if score #rp_job kbt.settings matches 1.. run scoreboard players set #gb_pick_ok kbt.settings 0
execute if score #rc_generating kbt.settings matches 1 run scoreboard players set #gb_pick_ok kbt.settings 0
execute if score #gp_loading kbt.settings matches 1.. run scoreboard players set #gb_pick_ok kbt.settings 0
execute if score #ki_busy kbt.settings matches 1 run scoreboard players set #gb_pick_ok kbt.settings 0
execute if score #sh_booth kbt.settings matches 1.. run scoreboard players set #gb_pick_ok kbt.settings 0
execute if score #sh_work kbt.settings matches 1 run scoreboard players set #gb_pick_ok kbt.settings 0
execute if score @s kbt.edit matches 1..3 run scoreboard players set #gb_pick_ok kbt.settings 0
execute unless score @s kbt.gb_bastion matches 0..3 run scoreboard players set #gb_pick_ok kbt.settings 0
execute if score @s kbt.gb_bastion matches 0 unless data storage kbt:gold_backups bridge[3] run scoreboard players set #gb_pick_ok kbt.settings 0
execute if score @s kbt.gb_bastion matches 2 unless data storage kbt:gold_backups housing[2] run scoreboard players set #gb_pick_ok kbt.settings 0
execute if score @s kbt.gb_bastion matches 2 if score @s kbt.gb_pick matches 4 run scoreboard players set #gb_pick_ok kbt.settings 0
execute if score @s kbt.gb_bastion matches 1 unless data storage kbt:gold_backups treasure[1] run scoreboard players set #gb_pick_ok kbt.settings 0
execute if score @s kbt.gb_bastion matches 3 unless data storage kbt:gold_backups stables[0] run scoreboard players set #gb_pick_ok kbt.settings 0
execute if score @s kbt.gb_bastion matches 1 if score @s kbt.gb_pick matches 3..4 run scoreboard players set #gb_pick_ok kbt.settings 0
execute if score @s kbt.gb_bastion matches 3 if score @s kbt.gb_pick matches 2..4 run scoreboard players set #gb_pick_ok kbt.settings 0
execute if score @s kbt.gb_mode matches 1 unless score @s kbt.gb_pick matches 5 run scoreboard players set #gb_pick_ok kbt.settings 0
execute unless score #gb_pick_ok kbt.settings matches 1 run tellraw @s {"text":"Backup menu expired or copying/editing is active. Open Backup Practice again.","color":"yellow"}
execute if score #gb_pick_ok kbt.settings matches 1 run function kbt:misc/gold/pick_valid
scoreboard players set @s kbt.gb_pick 0
scoreboard players enable @s kbt.gb_pick
