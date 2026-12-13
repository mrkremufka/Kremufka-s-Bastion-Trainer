data modify storage kbt:editor_loadout session.items set from entity @s Inventory
execute if entity @s[gamemode=survival] run data modify storage kbt:editor_loadout session.mode set value 0
execute if entity @s[gamemode=creative] run data modify storage kbt:editor_loadout session.mode set value 1
execute if entity @s[gamemode=adventure] run data modify storage kbt:editor_loadout session.mode set value 2
execute if entity @s[gamemode=spectator] run data modify storage kbt:editor_loadout session.mode set value 3
scoreboard players set @s kbt.el_edit 1
scoreboard players set @s kbt.edit 1
scoreboard players set @s kbt.el_menu 0
gamemode creative @s
clear @s
function kbt:loadout/editor/apply
scoreboard players set @s kbt.creator 1
execute positioned 1000 129 -1000 if entity @s[distance=..32] run function kbt:movement/creator/give_tools
execute positioned -1000 129 1001 if entity @s[distance=..32] run function kbt:routes/creator/give_route_wand
scoreboard players set @s kbt.creator 0
function kbt:loadout/editor/prompt
