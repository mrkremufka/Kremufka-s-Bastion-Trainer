data modify storage kbt:route_runtime stage_delete.item set from storage kbt:route_runtime stage_delete.queue[0]
data remove storage kbt:route_runtime stage_delete.queue[0]
execute store result score #rc_delete_index kbt.settings run data get storage kbt:route_runtime stage_delete.item.index
scoreboard players set #rc_delete_emit kbt.settings 1
execute if score #rc_delete_index kbt.settings = #rc_delete_target kbt.settings run scoreboard players set #rc_delete_emit kbt.settings 0
execute if score #rc_delete_index kbt.settings > #rc_delete_target kbt.settings run scoreboard players remove #rc_delete_index kbt.settings 1
execute if score #rc_delete_emit kbt.settings matches 1 store result storage kbt:route_runtime stage_delete.item.index int 1 run scoreboard players get #rc_delete_index kbt.settings
execute if score #rc_delete_emit kbt.settings matches 1 if data storage kbt:route_runtime stage_delete.item.elements[0] run data modify storage kbt:route_runtime stage_delete.item.elements[].stage set from storage kbt:route_runtime stage_delete.item.index
execute if score #rc_delete_emit kbt.settings matches 1 if score #rc_delete_last kbt.settings matches 1 if score #rc_delete_index kbt.settings = #rc_delete_count kbt.settings run data remove storage kbt:route_runtime stage_delete.item.elements[{type:5}]
execute if score #rc_delete_emit kbt.settings matches 1 run data modify storage kbt:route_runtime stage_delete.result append from storage kbt:route_runtime stage_delete.item
execute if data storage kbt:route_runtime stage_delete.queue[0] run function kbt:routes/creator/stages/delete_scan
