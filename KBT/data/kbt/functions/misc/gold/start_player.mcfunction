scoreboard players set #gb_start_ok kbt.settings 1
execute unless entity @s[predicate=kbt:in_nether] run scoreboard players set #gb_start_ok kbt.settings 0
execute if score #rp_job kbt.settings matches 1.. run scoreboard players set #gb_start_ok kbt.settings 0
execute if score #rc_generating kbt.settings matches 1 run scoreboard players set #gb_start_ok kbt.settings 0
execute if score #gp_loading kbt.settings matches 1.. run scoreboard players set #gb_start_ok kbt.settings 0
execute if score #ki_busy kbt.settings matches 1 run scoreboard players set #gb_start_ok kbt.settings 0
execute if score #sh_booth kbt.settings matches 1.. run scoreboard players set #gb_start_ok kbt.settings 0
execute if score #sh_work kbt.settings matches 1 run scoreboard players set #gb_start_ok kbt.settings 0
execute if score @s kbt.edit matches 1..3 run scoreboard players set #gb_start_ok kbt.settings 0
execute unless score #misc_bastion kbt.settings matches 0..3 run scoreboard players set #gb_start_ok kbt.settings 0
execute unless score #gb_mode kbt.settings matches 0..1 run scoreboard players set #gb_start_ok kbt.settings 0
execute unless score #gb_start_ok kbt.settings matches 1 run tellraw @s {"text":"Backup Practice: select a bastion and Learning/Practice in Misc Practice; start in the Nether after copying, editing or importing has finished.","color":"yellow"}
execute if score #gb_start_ok kbt.settings matches 1 run function kbt:misc/gold/select
