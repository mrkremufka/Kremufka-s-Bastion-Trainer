scoreboard players operation #rc_rank_action kbt.settings = @s kbt.mpl_rank
scoreboard players set @s kbt.mpl_rank 0
execute if score #rc_rank_action kbt.settings matches 8 run scoreboard players set @s kbt.mpl_tier 0
execute if score #rc_rank_action kbt.settings matches 8 run function kbt:movement/playlists/ui/render
execute unless score #rc_rank_action kbt.settings matches 8 run function kbt:movement/playlists/ranks/menu
