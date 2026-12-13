execute if entity @s[tag=kbt.rl_create] run scoreboard players set @e[type=minecraft:pufferfish,tag=kbt.rl_create,distance=..1.5] kbt.ui_cd 10
execute if entity @s[tag=kbt.rl_drafts] run scoreboard players set @e[type=minecraft:pufferfish,tag=kbt.rl_drafts,distance=..1.5] kbt.ui_cd 10
execute if entity @s[tag=kbt.rl_browser] run scoreboard players set @e[type=minecraft:pufferfish,tag=kbt.rl_browser,distance=..1.5] kbt.ui_cd 10
execute if entity @s[tag=kbt.rl_import] run scoreboard players set @e[type=minecraft:pufferfish,tag=kbt.rl_import,distance=..1.5] kbt.ui_cd 10
execute if entity @s[tag=kbt.ml_create] run scoreboard players set @e[type=minecraft:pufferfish,tag=kbt.ml_create,distance=..1.5] kbt.ui_cd 10
execute if entity @s[tag=kbt.ml_drafts] run scoreboard players set @e[type=minecraft:pufferfish,tag=kbt.ml_drafts,distance=..1.5] kbt.ui_cd 10
execute if entity @s[tag=kbt.ml_browser] run scoreboard players set @e[type=minecraft:pufferfish,tag=kbt.ml_browser,distance=..1.5] kbt.ui_cd 10
data merge entity @s {Health:1024.0f,HurtTime:0s,Motion:[0.0d,0.0d,0.0d]}
execute if entity @s[tag=kbt.rl_import] as @a[tag=kbt.route_lobby_clicker,limit=1] at @s run function kbt:share/import/open
execute if entity @s[tag=kbt.rl_create] as @a[tag=kbt.route_lobby_clicker,limit=1] at @s run function kbt:routes/lobby/buttons/open_creator
execute if entity @s[tag=kbt.rl_drafts] as @a[tag=kbt.route_lobby_clicker,limit=1] at @s run function kbt:routes/lobby/buttons/open_drafts
execute if entity @s[tag=kbt.rl_browser] as @a[tag=kbt.route_lobby_clicker,limit=1] at @s run function kbt:routes/lobby/buttons/open_browser
execute if entity @s[tag=kbt.ml_create] as @a[tag=kbt.route_lobby_clicker,limit=1] at @s run function kbt:movement/creator/button/open
execute if entity @s[tag=kbt.ml_drafts] as @a[tag=kbt.route_lobby_clicker,limit=1] at @s run function kbt:movement/creator/button/open_drafts
execute if entity @s[tag=kbt.ml_browser] as @a[tag=kbt.route_lobby_clicker,limit=1] at @s run function kbt:movement/creator/button/open_browser
execute if entity @s[tag=kbt.lobby_loadout] run scoreboard players set @e[type=minecraft:pufferfish,tag=kbt.lobby_loadout,distance=..1.5] kbt.ui_cd 10
execute if entity @s[tag=kbt.lobby_loadout] as @a[tag=kbt.route_lobby_clicker,limit=1] at @s run function kbt:routes/lobby/buttons/open_loadout
