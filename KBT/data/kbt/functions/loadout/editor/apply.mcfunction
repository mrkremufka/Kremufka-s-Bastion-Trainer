execute if data storage kbt:editor_loadout preset in minecraft:the_nether if block 1004 255 -1007 minecraft:air run function kbt:loadout/editor/apply_ready
execute if data storage kbt:editor_loadout preset in minecraft:the_nether unless block 1004 255 -1007 minecraft:air run tellraw @s {"text":"The editor inventory helper is unavailable. Your inventory was kept.","color":"red"}
