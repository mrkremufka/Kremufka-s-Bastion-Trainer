execute if entity @a[scores={kbt.el_edit=1}] run tellraw @s {"text":"The editor loadout is already being edited.","color":"yellow"}
execute unless entity @a[scores={kbt.el_edit=1}] in minecraft:the_nether if block 1004 255 -1007 minecraft:air run function kbt:loadout/editor/begin
execute in minecraft:the_nether unless block 1004 255 -1007 minecraft:air run tellraw @s {"text":"The inventory helper is unavailable. Try again.","color":"red"}
