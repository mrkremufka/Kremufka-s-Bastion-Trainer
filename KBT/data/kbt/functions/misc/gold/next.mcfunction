execute store result score #rc_target kbt.settings run data get storage kbt:gold_backups session.remaining[0]
data remove storage kbt:gold_backups session.remaining[0]
function kbt:movement/playlist/cancel
scoreboard players set #rp_request kbt.settings 2
scoreboard players set #gb_starting kbt.settings 1
function kbt:routes/practice/request
scoreboard players set #gb_starting kbt.settings 0
execute unless score #rp_job kbt.settings matches 2 run tellraw @s {"text":"Backup could not start. Open Backup Practice again when the arena is available.","color":"yellow"}
execute unless score #rp_job kbt.settings matches 2 run function kbt:misc/gold/cancel
