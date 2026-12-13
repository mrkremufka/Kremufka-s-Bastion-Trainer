execute if score @s kbt.el_menu matches 1 run data modify storage kbt:editor_loadout preset.items set from entity @s Inventory
execute if score @s kbt.el_menu matches 1 run data remove storage kbt:editor_loadout preset.items[{tag:{kbt_menu:1b}}]
execute if score @s kbt.el_menu matches 1 run tellraw @s {"text":"Editor loadout saved. It will be restored whenever you enter Route or Movement Creator.","color":"green"}
execute if score @s kbt.el_menu matches 2 run tellraw @s {"text":"Editor loadout changes cancelled.","color":"yellow"}
data modify storage kbt:loadouts runtime.items set from storage kbt:editor_loadout session.items
function kbt:loadout/restore
data remove storage kbt:loadouts runtime.items
execute if data storage kbt:editor_loadout session{mode:0} run gamemode survival @s
execute if data storage kbt:editor_loadout session{mode:1} run gamemode creative @s
execute if data storage kbt:editor_loadout session{mode:2} run gamemode adventure @s
execute if data storage kbt:editor_loadout session{mode:3} run gamemode spectator @s
scoreboard players set @s kbt.edit 0
scoreboard players set @s kbt.el_edit 0
data remove storage kbt:editor_loadout session
