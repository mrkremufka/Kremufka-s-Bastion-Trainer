# Command-block entry point. Keep the command block's position when selecting a player.
execute if entity @s[type=minecraft:player] at @s run function kbt:misc/gold/start_player
execute unless entity @s[type=minecraft:player] as @p[distance=..8] at @s run function kbt:misc/gold/start_player
