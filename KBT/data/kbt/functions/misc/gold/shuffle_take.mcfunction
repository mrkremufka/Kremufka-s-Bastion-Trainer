execute store result storage kbt:gold_backups session.draw int 1 run scoreboard players get @s kbt.settings
data modify storage kbt:gold_backups session.remaining append from storage kbt:gold_backups session.draw
tag @s remove kbt.gb_shuffle
kill @s
