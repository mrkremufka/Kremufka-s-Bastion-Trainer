# Private runtime identities: never add these records to kbt:routes records.
execute if score #rc_target kbt.settings matches 2000001 if data storage kbt:gold_backups bridge[{id:22}] run data modify storage kbt:route_runtime found set from storage kbt:gold_backups bridge[{id:22}]
execute if score #rc_target kbt.settings matches 2000002 if data storage kbt:gold_backups bridge[{id:24}] run data modify storage kbt:route_runtime found set from storage kbt:gold_backups bridge[{id:24}]
execute if score #rc_target kbt.settings matches 2000003 if data storage kbt:gold_backups bridge[{id:25}] run data modify storage kbt:route_runtime found set from storage kbt:gold_backups bridge[{id:25}]
execute if score #rc_target kbt.settings matches 2000004 if data storage kbt:gold_backups bridge[{id:26}] run data modify storage kbt:route_runtime found set from storage kbt:gold_backups bridge[{id:26}]
execute if score #rc_target kbt.settings matches 2000005 if data storage kbt:gold_backups housing[{id:22}] run data modify storage kbt:route_runtime found set from storage kbt:gold_backups housing[{id:22}]
execute if score #rc_target kbt.settings matches 2000006 if data storage kbt:gold_backups housing[{id:23}] run data modify storage kbt:route_runtime found set from storage kbt:gold_backups housing[{id:23}]
execute if score #rc_target kbt.settings matches 2000007 if data storage kbt:gold_backups housing[{id:24}] run data modify storage kbt:route_runtime found set from storage kbt:gold_backups housing[{id:24}]
execute if score #rc_target kbt.settings matches 2000008 if data storage kbt:gold_backups treasure[{id:22}] run data modify storage kbt:route_runtime found set from storage kbt:gold_backups treasure[{id:22}]
execute if score #rc_target kbt.settings matches 2000009 if data storage kbt:gold_backups treasure[{id:23}] run data modify storage kbt:route_runtime found set from storage kbt:gold_backups treasure[{id:23}]
execute if score #rc_target kbt.settings matches 2000010 if data storage kbt:gold_backups stables[{id:24}] run data modify storage kbt:route_runtime found set from storage kbt:gold_backups stables[{id:24}]
execute if score #rc_target kbt.settings matches 2000011 if data storage kbt:gold_backups bridge[{id:26}] run data modify storage kbt:route_runtime found set from storage kbt:gold_backups bridge[{id:26}]
execute if score #rc_target kbt.settings matches 2000012 if data storage kbt:gold_backups housing[{id:22}] run data modify storage kbt:route_runtime found set from storage kbt:gold_backups housing[{id:22}]
execute if score #rc_target kbt.settings matches 2000013 if data storage kbt:gold_backups treasure[{id:22}] run data modify storage kbt:route_runtime found set from storage kbt:gold_backups treasure[{id:22}]
execute if score #rc_target kbt.settings matches 2000014 if data storage kbt:gold_backups stables[{id:24}] run data modify storage kbt:route_runtime found set from storage kbt:gold_backups stables[{id:24}]
execute if data storage kbt:route_runtime found run function kbt:misc/gold/resolve_found
execute if data storage kbt:route_runtime found if score #rc_target kbt.settings matches 2000011..2000014 run function kbt:misc/gold/all/build
