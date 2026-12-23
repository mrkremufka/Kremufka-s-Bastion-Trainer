function kbt:routes/practice/hooks/finish
scoreboard players set #rp_active kbt.settings 0
scoreboard players set @s kbt.run 0
tag @s remove kbt.rp_runner
execute in minecraft:the_nether run function kbt:routes/practice/cleanup
function kbt:practice/difficulty
difficulty easy
clear @s
scoreboard players set #sj_repeat kbt.settings 0
execute if entity @s[tag=kbt.sj_practice] if score #sj_loop kbt.settings matches 1 run scoreboard players set #sj_repeat kbt.settings 1
execute unless score #sj_repeat kbt.settings matches 1 unless entity @s[tag=kbt.mv_playlist] run function kbt:routes/practice/lobby_teleport
execute if entity @s[tag=kbt.mv_playlist] unless data storage kbt:movement_playlist session.remaining[0] unless score #mpl_loop kbt.settings matches 1 run function kbt:routes/practice/lobby_teleport
execute at @s run playsound minecraft:entity.experience_orb.pickup master @s ~ ~ ~ 1 1
execute unless score #rt_phase_summary kbt.settings matches 1 if score #rt_new_pb kbt.settings matches 1 unless score #mv_playlist kbt.settings matches 1 at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1
execute if score #rt_phase_summary kbt.settings matches 1 if score #ph_summary_new_pb kbt.settings matches 1 unless score #mv_playlist kbt.settings matches 1 at @s run playsound minecraft:entity.player.levelup master @s ~ ~ ~ 1 1
execute if entity @s[tag=kbt.mv_playlist] if score #mv_playlist kbt.settings matches 1 run function kbt:movement/playlist/completed
execute if entity @s[tag=kbt.sj_practice] unless score #sj_repeat kbt.settings matches 1 run function kbt:movement/specific/loop/cancel
execute if score #sj_repeat kbt.settings matches 1 run function kbt:movement/specific/loop/repeat
execute unless data storage kbt:route_practice route{practice_all:1b} if entity @s[tag=kbt.gb_session] if data storage kbt:route_practice route{gold_backup:1b} run function kbt:misc/gold/completed
execute if data storage kbt:route_practice route{practice_all:1b} run function kbt:misc/gold/completed_all
