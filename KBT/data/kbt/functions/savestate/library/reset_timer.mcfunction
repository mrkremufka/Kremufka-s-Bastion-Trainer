data modify storage kbt:savestate current.player.scores.kbt_gp_time set value 0
data modify storage kbt:savestate current.player.scores.kbt_gp_hud set value 0
data modify storage kbt:savestate current.scores.rt_ticks set value 0
data modify storage kbt:savestate current.scores.ph_ticks set value 0
data modify storage kbt:savestate current.scores.mv_total set value 0
execute if data storage kbt:savestate current.timer.session run data modify storage kbt:savestate current.timer.session.ticks set value 0
execute if data storage kbt:savestate current.timer.session run data modify storage kbt:savestate current.timer.session.splits set value []
data remove storage kbt:savestate current.timer.split
scoreboard players set #rt_previous kbt.settings 0
scoreboard players set #rt_segment kbt.settings 0
scoreboard players set #rt_hud kbt.settings 0
scoreboard players set #rank_trial_ticks kbt.settings 0
