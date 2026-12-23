difficulty easy
function kbt:movement/playlist/cancel
execute if score @s kbt.ri_sort matches 1 run function kbt:routes/practice/inv/sort/cancel_silent
function kbt:routes/practice/stop
tag @s remove kbt.rp_respawn
tag @s remove kbt.rp_phase_respawn
scoreboard players set @s kbt.run 0
function kbt:practice/clear_drops
clear @s
gamemode adventure @s
function kbt:routes/practice/lobby_teleport
execute in minecraft:the_nether at @s run function kbt:practice/extinguish
function kbt:practice/difficulty
scoreboard players enable @s kbt.rp_action
