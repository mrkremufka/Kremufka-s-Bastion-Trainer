scoreboard players set @s kbt.rc_menu 0
execute unless score #ss_lib_ready kbt.settings matches 1 run tellraw @s {"text":"Savestates are still loading.","color":"yellow"}
execute if score #ss_lib_ready kbt.settings matches 1 run function kbt:routes/creator/savestate/show
scoreboard players enable @s kbt.rc_menu
