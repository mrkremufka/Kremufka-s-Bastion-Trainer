data modify storage kbt:route_rank view set value {playlist:1b}
data modify storage kbt:route_rank thresholds set value {}
scoreboard players set #rank_count kbt.settings 0
scoreboard players set #rank_sum kbt.settings 0
scoreboard players set #rank_average_cs kbt.settings 0
scoreboard players set #rank_5 kbt.settings 5
execute unless data storage kbt:movement_playlists display_id run function kbt:movement/playlists/stats/read_default
execute if data storage kbt:movement_playlists display_id run function kbt:movement/playlists/stats/read
function kbt:route_browser/catalog/rank/classify
execute as @e[type=minecraft:armor_stand,tag=kbt.mv_rank_text] run data modify entity @s CustomName set from storage kbt:route_rank view.label
