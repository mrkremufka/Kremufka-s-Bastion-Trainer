execute in minecraft:the_nether if block 1004 255 -1007 minecraft:air run function kbt:routes/creator/text/book_plain_active
execute in minecraft:the_nether unless block 1004 255 -1007 minecraft:air run tellraw @s {"text":"Could not open the text book. Your previous book was kept. Try again.","color":"red"}
