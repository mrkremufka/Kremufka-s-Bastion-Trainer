data modify storage kbt:playlist_stats playlist set from storage kbt:movement_playlists runtime.selected
function kbt:movement/playlists/stats/key
function kbt:movement/playlists/stats/load
scoreboard players set #mpl_stats_best kbt.settings 2147483647
execute store result score #mpl_stats_best kbt.settings run data get storage kbt:playlist_stats record.best
execute if score #mpl_stats_best kbt.settings matches 1..214748363 run scoreboard players operation #mv_pb_ticks kbt.settings = #mpl_stats_best kbt.settings
data modify storage kbt:movement_rank queue set from storage kbt:playlist_stats playlist.trial_ids
function kbt:movement/playlists/ranks/sum
data modify storage kbt:route_rank samples set from storage kbt:playlist_stats record.recent
execute if data storage kbt:route_rank samples[10] run function kbt:route_browser/catalog/rank/trim
execute if data storage kbt:route_rank samples[0] run function kbt:route_browser/catalog/rank/sum
execute if score #rank_count kbt.settings matches 1..10 run function kbt:route_browser/catalog/rank/average
