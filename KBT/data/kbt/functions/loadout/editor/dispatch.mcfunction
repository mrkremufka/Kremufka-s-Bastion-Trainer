execute in minecraft:the_nether if block 1004 255 -1007 minecraft:air run function kbt:loadout/editor/finish
execute if score @s kbt.el_edit matches 1 run tellraw @s {"text":"The inventory helper is unavailable. Your edit is kept; try Save or Cancel again.","color":"yellow"}
scoreboard players set @s kbt.el_menu 0
execute if score @s kbt.el_edit matches 1 run scoreboard players enable @s kbt.el_menu
