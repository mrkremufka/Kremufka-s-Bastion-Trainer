execute if score @s kbt.el_edit matches 1 run function kbt:loadout/editor/prompt
execute if score @s kbt.el_edit matches 1 run scoreboard players set @s kbt.loadout 0
execute if score @s kbt.loadout matches 1 run function kbt:loadout/edit/1
execute if score @s kbt.loadout matches 2 run function kbt:loadout/edit/2
execute if score @s kbt.loadout matches 3 run function kbt:loadout/edit/3
execute if score @s kbt.loadout matches 4 run function kbt:loadout/choose/1
execute if score @s kbt.loadout matches 5 run function kbt:loadout/choose/2
execute if score @s kbt.loadout matches 6 run function kbt:loadout/choose/3
execute if score @s kbt.loadout matches 7 run function kbt:loadout/save
execute if score @s kbt.loadout matches 8 run function kbt:loadout/menu
execute if score @s kbt.loadout matches 9 run scoreboard players set #reverse_pickaxe kbt.settings 0
execute if score @s kbt.loadout matches 10 run scoreboard players set #reverse_pickaxe kbt.settings 1
execute if score @s kbt.loadout matches 11 run scoreboard players set #savestate_tool kbt.settings 0
execute if score @s kbt.loadout matches 12 run scoreboard players set #savestate_tool kbt.settings 1
execute if score @s kbt.loadout matches 9..12 run function kbt:loadout/menu
execute if score @s kbt.loadout matches 13..15 run function kbt:loadout/rename/start
execute if score @s kbt.loadout matches 16 run function kbt:loadout/rename/apply
execute if score @s kbt.loadout matches 17 run function kbt:loadout/rename/clear
execute if score @s kbt.loadout matches 17 run function kbt:loadout/menu
execute if score @s kbt.loadout matches 18 run scoreboard players set #reverse_savestate kbt.settings 0
execute if score @s kbt.loadout matches 19 run scoreboard players set #reverse_savestate kbt.settings 1
execute if score @s kbt.loadout matches 18..19 run function kbt:loadout/menu
scoreboard players set @s kbt.loadout 0
scoreboard players enable @s kbt.loadout
