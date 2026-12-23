execute unless score #rp_job kbt.settings matches 1.. in minecraft:the_nether if block 1004 255 -1007 minecraft:air run function kbt:routes/creator/showcase/book
execute in minecraft:the_nether unless block 1004 255 -1007 minecraft:air run tellraw @s {"text":"The book helper is unavailable. Your previous showcase book was kept.","color":"red"}
