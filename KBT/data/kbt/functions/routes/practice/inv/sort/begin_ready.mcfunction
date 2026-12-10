execute in minecraft:the_nether run forceload add 1004 -1007
scoreboard players set #ri_helper_ok kbt.settings 0
execute in minecraft:the_nether if block 1004 255 -1007 minecraft:air run scoreboard players set #ri_helper_ok kbt.settings 1
execute if score #ri_helper_ok kbt.settings matches 0 run tellraw @s {"text":"Loadout helper position is blocked Cannot open hotbar sorter","color":"red"}
execute if score #ri_helper_ok kbt.settings matches 1 run function kbt:routes/practice/inv/sort/begin_enter
