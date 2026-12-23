execute unless block 1004 255 -1007 minecraft:air run scoreboard players set #rc_show_valid kbt.settings 0
execute if score #rc_show_valid kbt.settings matches 1 run function kbt:routes/creator/showcase/render_ready
