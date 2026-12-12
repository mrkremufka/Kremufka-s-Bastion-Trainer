data modify storage kbt:playlist_stats playlist set value {id:-1,trial_ids:[]}
data modify storage kbt:playlist_stats playlist.trial_ids set from storage kbt:movement_rank pool
scoreboard players operation #mr_playlist_id kbt.settings = #mr_bastion kbt.settings
scoreboard players add #mr_playlist_id kbt.settings 1
scoreboard players set #mr_negative kbt.settings -1
scoreboard players operation #mr_playlist_id kbt.settings *= #mr_negative kbt.settings
execute store result storage kbt:playlist_stats playlist.id int 1 run scoreboard players get #mr_playlist_id kbt.settings
function kbt:movement/playlists/stats/key
