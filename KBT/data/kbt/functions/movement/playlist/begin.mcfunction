function kbt:routes/practice/stop
function kbt:movement/playlist/cancel
data modify storage kbt:movement_playlist session set value {active:1b,bastion:0,current_id:0,completed:0,round:0,remaining:[],pool:[]}
data modify storage kbt:movement_playlist session.pool set from storage kbt:movement_playlist pool
execute store result storage kbt:movement_playlist session.bastion int 1 run scoreboard players get #mv_bastion kbt.settings
data remove storage kbt:movement_playlists display_id
scoreboard players operation #mpl_stats_choice kbt.settings = #mv_choice kbt.settings
scoreboard players set #mv_pb_view kbt.settings -1
scoreboard players set #mv_playlist kbt.settings 1
scoreboard players set #mv_total kbt.settings 0
scoreboard players set #mv_clock_started kbt.settings 0
scoreboard players set #mv_pb_eligible kbt.settings 1
tag @s add kbt.mv_playlist
tag @s add kbt.mv_context
tag @s add kbt.rp_context
scoreboard players operation #mr_bastion kbt.settings = #mv_bastion kbt.settings
data modify storage kbt:movement_rank pool set from storage kbt:movement_playlist session.pool
function kbt:movement/playlists/stats/default_key
data modify storage kbt:movement_playlist session.stats_key set from storage kbt:playlist_stats key
function kbt:movement/playlist/next
