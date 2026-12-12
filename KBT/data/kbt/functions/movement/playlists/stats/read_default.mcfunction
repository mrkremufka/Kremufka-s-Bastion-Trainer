scoreboard players operation #mr_bastion kbt.settings = #mv_choice kbt.settings
function kbt:movement/playlists/stats/default_pool
data modify storage kbt:movement_rank queue set from storage kbt:movement_rank pool
function kbt:movement/playlists/ranks/sum
function kbt:movement/playlists/stats/default_key
function kbt:movement/playlists/stats/load
data modify storage kbt:route_rank samples set from storage kbt:playlist_stats record.recent
execute if data storage kbt:route_rank samples[10] run function kbt:route_browser/catalog/rank/trim
execute if data storage kbt:route_rank samples[0] run function kbt:route_browser/catalog/rank/sum
execute if score #rank_count kbt.settings matches 0 if score #mv_pb_ticks kbt.settings matches 1..214748363 run scoreboard players operation #rank_sum kbt.settings = #mv_pb_ticks kbt.settings
execute if score #rank_count kbt.settings matches 0 if score #mv_pb_ticks kbt.settings matches 1..214748363 run scoreboard players set #rank_count kbt.settings 1
execute if score #rank_count kbt.settings matches 1..10 run function kbt:route_browser/catalog/rank/average
