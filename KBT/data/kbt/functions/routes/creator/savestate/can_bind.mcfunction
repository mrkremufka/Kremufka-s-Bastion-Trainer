scoreboard players set #rc_ss_ok kbt.settings 1
execute unless score #ss_lib_ready kbt.settings matches 1 run scoreboard players set #rc_ss_ok kbt.settings 0
execute unless entity @s[predicate=kbt:in_nether] run scoreboard players set #rc_ss_ok kbt.settings 0
execute if data storage kbt:routes draft{mode:"movement"} run scoreboard players set #rc_ss_ok kbt.settings 0
execute if score #ss_archive_job kbt.settings matches 1.. run scoreboard players set #rc_ss_ok kbt.settings 0
execute if score #gp_loading kbt.settings matches 1.. run scoreboard players set #rc_ss_ok kbt.settings 0
execute if score #rp_job kbt.settings matches 1.. run scoreboard players set #rc_ss_ok kbt.settings 0
execute if score #rp_active kbt.settings matches 1 run scoreboard players set #rc_ss_ok kbt.settings 0
execute if score #rc_generating kbt.settings matches 1 run scoreboard players set #rc_ss_ok kbt.settings 0
execute if score #lava_wait kbt.settings matches 1.. run scoreboard players set #rc_ss_ok kbt.settings 0
execute if score #cs_job kbt.settings matches 1..2 run scoreboard players set #rc_ss_ok kbt.settings 0
execute if score #sh_booth kbt.settings matches 1.. run scoreboard players set #rc_ss_ok kbt.settings 0
execute if score #sh_work kbt.settings matches 1 run scoreboard players set #rc_ss_ok kbt.settings 0
execute if score #sh_active kbt.settings matches 1.. run scoreboard players set #rc_ss_ok kbt.settings 0
execute if score #ss_wait kbt.settings matches 1 run scoreboard players set #rc_ss_ok kbt.settings 0
execute in minecraft:the_nether run function kbt:routes/setup/check_chunks
execute in minecraft:the_nether unless block 1004 255 -1007 minecraft:air run scoreboard players set #rc_ss_ok kbt.settings 0
execute in minecraft:the_nether unless block 1004 254 -1007 minecraft:air run scoreboard players set #rc_ss_ok kbt.settings 0
execute in minecraft:the_nether unless block 1005 254 -1007 minecraft:air run scoreboard players set #rc_ss_ok kbt.settings 0
execute in minecraft:the_nether unless block 1005 255 -1007 minecraft:air run scoreboard players set #rc_ss_ok kbt.settings 0
execute unless score #rc_loaded kbt.settings matches 1 run scoreboard players set #rc_ss_ok kbt.settings 0
execute if score #rc_ss_ok kbt.settings matches 0 run tellraw @s {"text":"Cannot bind savestate right now. Make sure you are in the Nether editor and the arena is idle.","color":"yellow"}
