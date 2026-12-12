data modify storage kbt:playlist_stats key set from storage kbt:movement_playlist session.stats_key
function kbt:movement/playlists/stats/load
execute store result score #mpl_stats_best kbt.settings run data get storage kbt:playlist_stats record.best
execute if score #mv_total kbt.settings < #mpl_stats_best kbt.settings store result storage kbt:playlist_stats record.best int 1 run scoreboard players get #mv_total kbt.settings
data modify storage kbt:playlist_stats sample set value {ticks:0}
execute store result storage kbt:playlist_stats sample.ticks int 1 run scoreboard players get #mv_total kbt.settings
data modify storage kbt:playlist_stats record.recent append from storage kbt:playlist_stats sample
execute if data storage kbt:playlist_stats record.recent[10] run data remove storage kbt:playlist_stats record.recent[0]
data modify storage kbt:playlist_stats kept append from storage kbt:playlist_stats record
data modify storage kbt:playlist_bests records set from storage kbt:playlist_stats kept
scoreboard players set #mv_pb_view kbt.settings -1
