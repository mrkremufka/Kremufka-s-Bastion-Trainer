function kbt:misc/gold/cancel
tag @s remove kbt.gb_menu
data modify storage kbt:gold_backups session set value {remaining:[],mode:0}
execute store result storage kbt:gold_backups session.mode int 1 run scoreboard players get @s kbt.gb_mode
execute if score @s kbt.gb_mode matches 0 if score @s kbt.gb_bastion matches 0 if score @s kbt.gb_pick matches 1 run data modify storage kbt:gold_backups session.remaining append value 2000001
execute if score @s kbt.gb_mode matches 0 if score @s kbt.gb_bastion matches 0 if score @s kbt.gb_pick matches 2 run data modify storage kbt:gold_backups session.remaining append value 2000002
execute if score @s kbt.gb_mode matches 0 if score @s kbt.gb_bastion matches 0 if score @s kbt.gb_pick matches 3 run data modify storage kbt:gold_backups session.remaining append value 2000003
execute if score @s kbt.gb_mode matches 0 if score @s kbt.gb_bastion matches 0 if score @s kbt.gb_pick matches 4 run data modify storage kbt:gold_backups session.remaining append value 2000004
execute if score @s kbt.gb_mode matches 0 if score @s kbt.gb_bastion matches 2 if score @s kbt.gb_pick matches 1 run data modify storage kbt:gold_backups session.remaining append value 2000005
execute if score @s kbt.gb_mode matches 0 if score @s kbt.gb_bastion matches 2 if score @s kbt.gb_pick matches 2 run data modify storage kbt:gold_backups session.remaining append value 2000006
execute if score @s kbt.gb_mode matches 0 if score @s kbt.gb_bastion matches 2 if score @s kbt.gb_pick matches 3 run data modify storage kbt:gold_backups session.remaining append value 2000007
execute if score @s kbt.gb_mode matches 0 if score @s kbt.gb_bastion matches 1 if score @s kbt.gb_pick matches 1 run data modify storage kbt:gold_backups session.remaining append value 2000008
execute if score @s kbt.gb_mode matches 0 if score @s kbt.gb_bastion matches 1 if score @s kbt.gb_pick matches 2 run data modify storage kbt:gold_backups session.remaining append value 2000009
execute if score @s kbt.gb_mode matches 0 if score @s kbt.gb_bastion matches 3 if score @s kbt.gb_pick matches 1 run data modify storage kbt:gold_backups session.remaining append value 2000010
execute if score @s kbt.gb_mode matches 0 if score @s kbt.gb_pick matches 5 run function kbt:misc/gold/shuffle
execute if score @s kbt.gb_mode matches 1 if score @s kbt.gb_bastion matches 0 run data modify storage kbt:gold_backups session.remaining append value 2000011
execute if score @s kbt.gb_mode matches 1 if score @s kbt.gb_bastion matches 2 run data modify storage kbt:gold_backups session.remaining append value 2000012
execute if score @s kbt.gb_mode matches 1 if score @s kbt.gb_bastion matches 1 run data modify storage kbt:gold_backups session.remaining append value 2000013
execute if score @s kbt.gb_mode matches 1 if score @s kbt.gb_bastion matches 3 run data modify storage kbt:gold_backups session.remaining append value 2000014
tag @s add kbt.gb_session
function kbt:misc/gold/next
