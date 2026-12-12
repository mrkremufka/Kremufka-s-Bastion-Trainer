execute store result score #rc_target kbt.settings run data get storage kbt:movement_rank queue[0]
scoreboard players set #rc_catalog_op kbt.settings 0
function kbt:routes/creator/catalog/scan_begin
execute if data storage kbt:route_runtime found{mode:"movement"} if data storage kbt:route_runtime found.rank_thresholds{enabled:1b} run function kbt:movement/playlists/ranks/sum_trial
data remove storage kbt:movement_rank queue[0]
execute if data storage kbt:movement_rank queue[0] run function kbt:movement/playlists/ranks/sum_next
