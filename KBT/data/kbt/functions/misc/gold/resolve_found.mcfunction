# The physical snapshots retain their original location; runtime/PB identities are separate.
data modify storage kbt:route_runtime found.layout.snapshot_id set from storage kbt:route_runtime found.id
execute store result storage kbt:route_runtime found.id int 1 run scoreboard players get #rc_target kbt.settings
data modify storage kbt:route_runtime found.gold_backup set value 1b
execute store result storage kbt:route_runtime found.gold_mode int 1 run scoreboard players get #gb_mode kbt.settings
execute if data storage kbt:gold_backups session.mode run data modify storage kbt:route_runtime found.gold_mode set from storage kbt:gold_backups session.mode
execute if score #rp_restart kbt.settings matches 1 if data storage kbt:route_practice route{gold_backup:1b} run data modify storage kbt:route_runtime found.gold_mode set from storage kbt:route_practice route.gold_mode
