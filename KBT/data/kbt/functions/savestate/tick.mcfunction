execute in minecraft:the_nether if score #ss_wait kbt.settings matches 1 unless entity @a[tag=kbt.ss_waiting,predicate=kbt:in_nether,scores={kbt.hp=1..}] run function kbt:savestate/cancel
execute unless score #ss_wait kbt.settings matches 1 as @a[tag=kbt.ss_waiting] run function kbt:savestate/recover_player
execute as @a[tag=kbt.ss_health_job] at @s run function kbt:savestate/player/health/finish
execute in minecraft:the_nether unless score #ss_wait kbt.settings matches 1 if score #ss_has_frozen kbt.settings matches 1 run function kbt:savestate/check_frozen
execute in minecraft:the_nether if score #ss_player_job kbt.settings matches 1 as @a[tag=kbt.ss_player_job] at @s run function kbt:savestate/player/fire/tick
execute in minecraft:the_nether unless score #ss_player_job kbt.settings matches 1 if score #ss_has_cell kbt.settings matches 1 run function kbt:savestate/check_cell
execute as @a[tag=kbt.ss_waiting,tag=!kbt.ss_player_job,tag=!kbt.ss_health_job] at @s run function kbt:savestate/wait
execute unless score #savestate_tool kbt.settings matches 1 as @a[scores={kbt.sa_wood=1..}] at @s run function kbt:savestate/input
execute if score #savestate_tool kbt.settings matches 1 as @a[scores={kbt.sh_wood=1..}] at @s run function kbt:savestate/input
execute unless score #savestate_tool kbt.settings matches 1 as @a[scores={kbt.sa_stone=1..}] at @s run function kbt:savestate/input
execute if score #savestate_tool kbt.settings matches 1 as @a[scores={kbt.sh_stone=1..}] at @s run function kbt:savestate/input
execute unless score #savestate_tool kbt.settings matches 1 as @a[scores={kbt.sa_iron=1..}] at @s run function kbt:savestate/input
execute if score #savestate_tool kbt.settings matches 1 as @a[scores={kbt.sh_iron=1..}] at @s run function kbt:savestate/input
execute unless score #savestate_tool kbt.settings matches 1 as @a[scores={kbt.sa_gold=1..}] at @s run function kbt:savestate/input
execute if score #savestate_tool kbt.settings matches 1 as @a[scores={kbt.sh_gold=1..}] at @s run function kbt:savestate/input
execute unless score #savestate_tool kbt.settings matches 1 as @a[scores={kbt.sa_diamond=1..}] at @s run function kbt:savestate/input
execute if score #savestate_tool kbt.settings matches 1 as @a[scores={kbt.sh_diamond=1..}] at @s run function kbt:savestate/input
execute unless score #savestate_tool kbt.settings matches 1 as @a[scores={kbt.sa_nether=1..}] at @s run function kbt:savestate/input
execute if score #savestate_tool kbt.settings matches 1 as @a[scores={kbt.sh_nether=1..}] at @s run function kbt:savestate/input
function kbt:savestate/library/tick
execute as @a[scores={kbt.ss_save=1..}] in minecraft:the_nether run function kbt:savestate/pending/input
execute unless score #ss_archive_job kbt.settings matches 1.. if data storage kbt:savestate_library unsaved unless entity @a[tag=kbt.ss_unsaved] run data remove storage kbt:savestate_library unsaved
execute unless data storage kbt:savestate_library unsaved run tag @a remove kbt.ss_unsaved
scoreboard players enable @a[tag=kbt.ss_unsaved] kbt.ss_save
function kbt:savestate/reset_drops
