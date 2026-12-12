scoreboard players enable @s kbt.mpl_rank
data modify storage kbt:movement_rank queue set from storage kbt:movement_playlists draft.trial_ids
function kbt:movement/playlists/ranks/sum
tellraw @s {"text":"--- RANK THRESHOLDS ---","color":"red","bold":true}
tellraw @s {"text":"Automatically summed from the ranked Movement Trials in this playlist. Trials without configured thresholds are skipped.","color":"gray"}
tellraw @s {"text":"Edit each trial to change its thresholds. Ranks use the average of the last 10 completed playlist runs, or all available if fewer.","color":"gray"}
tellraw @s {"text":"","color":"gray","extra":[{"text":"C","color":"#181C26"},{"text":"o","color":"#3C4250"},{"text":"a","color":"#616979"},{"text":"l","color":"#858FA3"},{"text":": fallback for times slower than Iron"}]}
scoreboard players set #rc_rank_time kbt.settings 0
execute store result score #rc_rank_time kbt.settings run data get storage kbt:route_rank thresholds.iron
function kbt:movement/playlists/ranks/format
execute unless score #rc_rank_time kbt.settings matches 1.. run tellraw @s {"text":"Iron: Unset","color":"gray"}
execute if score #rc_rank_time kbt.settings matches 1.. run tellraw @s [{"text":"","extra":[{"text":"I","color":"#687B91"},{"text":"r","color":"#96A5B6"},{"text":"o","color":"#C4D0DA"},{"text":"n","color":"#F2FAFF"}]},{"text":": ","color":"white"},{"color":"white","storage":"kbt:rank_editor","nbt":"formatted.seconds"},{"text":".","color":"white"},{"color":"white","storage":"kbt:rank_editor","nbt":"formatted.pad"},{"color":"white","storage":"kbt:rank_editor","nbt":"formatted.centis"},{"text":"s","color":"white"}]
scoreboard players set #rc_rank_time kbt.settings 0
execute store result score #rc_rank_time kbt.settings run data get storage kbt:route_rank thresholds.gold
function kbt:movement/playlists/ranks/format
execute unless score #rc_rank_time kbt.settings matches 1.. run tellraw @s {"text":"Gold: Unset","color":"gray"}
execute if score #rc_rank_time kbt.settings matches 1.. run tellraw @s [{"text":"","extra":[{"text":"G","color":"#C84A00"},{"text":"o","color":"#DA7800"},{"text":"l","color":"#EDA700"},{"text":"d","color":"#FFD500"}]},{"text":": ","color":"white"},{"color":"white","storage":"kbt:rank_editor","nbt":"formatted.seconds"},{"text":".","color":"white"},{"color":"white","storage":"kbt:rank_editor","nbt":"formatted.pad"},{"color":"white","storage":"kbt:rank_editor","nbt":"formatted.centis"},{"text":"s","color":"white"}]
scoreboard players set #rc_rank_time kbt.settings 0
execute store result score #rc_rank_time kbt.settings run data get storage kbt:route_rank thresholds.emerald
function kbt:movement/playlists/ranks/format
execute unless score #rc_rank_time kbt.settings matches 1.. run tellraw @s {"text":"Emerald: Unset","color":"gray"}
execute if score #rc_rank_time kbt.settings matches 1.. run tellraw @s [{"text":"","extra":[{"text":"E","color":"#007A2F"},{"text":"m","color":"#0D9027"},{"text":"e","color":"#1AA61F"},{"text":"r","color":"#26BC18"},{"text":"a","color":"#33D310"},{"text":"l","color":"#40E908"},{"text":"d","color":"#4DFF00"}]},{"text":": ","color":"white"},{"color":"white","storage":"kbt:rank_editor","nbt":"formatted.seconds"},{"text":".","color":"white"},{"color":"white","storage":"kbt:rank_editor","nbt":"formatted.pad"},{"color":"white","storage":"kbt:rank_editor","nbt":"formatted.centis"},{"text":"s","color":"white"}]
scoreboard players set #rc_rank_time kbt.settings 0
execute store result score #rc_rank_time kbt.settings run data get storage kbt:route_rank thresholds.diamond
function kbt:movement/playlists/ranks/format
execute unless score #rc_rank_time kbt.settings matches 1.. run tellraw @s {"text":"Diamond: Unset","color":"gray"}
execute if score #rc_rank_time kbt.settings matches 1.. run tellraw @s [{"text":"","extra":[{"text":"D","color":"#0068A8"},{"text":"i","color":"#1181B6"},{"text":"a","color":"#229AC5"},{"text":"m","color":"#33B4D4"},{"text":"o","color":"#44CDE2"},{"text":"n","color":"#55E6F0"},{"text":"d","color":"#66FFFF"}]},{"text":": ","color":"white"},{"color":"white","storage":"kbt:rank_editor","nbt":"formatted.seconds"},{"text":".","color":"white"},{"color":"white","storage":"kbt:rank_editor","nbt":"formatted.pad"},{"color":"white","storage":"kbt:rank_editor","nbt":"formatted.centis"},{"text":"s","color":"white"}]
scoreboard players set #rc_rank_time kbt.settings 0
execute store result score #rc_rank_time kbt.settings run data get storage kbt:route_rank thresholds.netherite
function kbt:movement/playlists/ranks/format
execute unless score #rc_rank_time kbt.settings matches 1.. run tellraw @s {"text":"Netherite: Unset","color":"gray"}
execute if score #rc_rank_time kbt.settings matches 1.. run tellraw @s [{"text":"","extra":[{"text":"N","color":"#210033"},{"text":"e","color":"#30054C"},{"text":"t","color":"#400A66"},{"text":"h","color":"#4F0F80"},{"text":"e","color":"#5E1499"},{"text":"r","color":"#6D19B2"},{"text":"i","color":"#7C1ECC"},{"text":"t","color":"#8C23E6"},{"text":"e","color":"#9B28FF"}]},{"text":": ","color":"white"},{"color":"white","storage":"kbt:rank_editor","nbt":"formatted.seconds"},{"text":".","color":"white"},{"color":"white","storage":"kbt:rank_editor","nbt":"formatted.pad"},{"color":"white","storage":"kbt:rank_editor","nbt":"formatted.centis"},{"text":"s","color":"white"}]
scoreboard players set #rc_rank_time kbt.settings 0
execute store result score #rc_rank_time kbt.settings run data get storage kbt:route_rank thresholds.tas
function kbt:movement/playlists/ranks/format
execute unless score #rc_rank_time kbt.settings matches 1.. run tellraw @s {"text":"TAS: Unset","color":"gray"}
execute if score #rc_rank_time kbt.settings matches 1.. run tellraw @s [{"text":"","extra":[{"text":"T","color":"#7900C9"},{"text":"A","color":"#BC19DE"},{"text":"S","color":"#FF32F2"}]},{"text":": ","color":"white"},{"color":"white","storage":"kbt:rank_editor","nbt":"formatted.seconds"},{"text":".","color":"white"},{"color":"white","storage":"kbt:rank_editor","nbt":"formatted.pad"},{"color":"white","storage":"kbt:rank_editor","nbt":"formatted.centis"},{"text":"s","color":"white"}]
tellraw @s {"text":"[Back to Playlist Editor]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger kbt.mpl_rank set 8"}}
