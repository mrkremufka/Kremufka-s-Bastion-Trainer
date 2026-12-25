function kbt:routes/creator/history/push
scoreboard players operation #rc_delete_target kbt.settings = #rc_stage kbt.settings
scoreboard players operation #rc_delete_count kbt.settings = #rc_count kbt.settings
scoreboard players remove #rc_delete_count kbt.settings 1
scoreboard players set #rc_delete_last kbt.settings 0
execute if score #rc_delete_target kbt.settings = #rc_count kbt.settings run scoreboard players set #rc_delete_last kbt.settings 1
scoreboard players operation #rc_delete_show_all kbt.settings = #rc_show_all kbt.settings
data modify storage kbt:route_runtime stage_delete set value {queue:[],result:[]}
data modify storage kbt:route_runtime stage_delete.queue set from storage kbt:routes draft.stages
execute if data storage kbt:route_runtime stage_delete.queue[0] run function kbt:routes/creator/stages/delete_scan
execute unless data storage kbt:route_runtime stage_delete.result[0] run data modify storage kbt:route_runtime stage_delete.result append value {index:1,elements:[]}
data modify storage kbt:routes draft.stages set from storage kbt:route_runtime stage_delete.result

scoreboard players set #rc_delete_endpoint kbt.settings 0
execute if data storage kbt:routes draft.start.stage store result score #rc_delete_endpoint kbt.settings run data get storage kbt:routes draft.start.stage
execute if score #rc_delete_endpoint kbt.settings = #rc_delete_target kbt.settings run data remove storage kbt:routes draft.start
execute if score #rc_delete_endpoint kbt.settings > #rc_delete_target kbt.settings run scoreboard players remove #rc_delete_endpoint kbt.settings 1
execute if data storage kbt:routes draft.start.stage store result storage kbt:routes draft.start.stage int 1 run scoreboard players get #rc_delete_endpoint kbt.settings
scoreboard players set #rc_delete_endpoint kbt.settings 0
execute if data storage kbt:routes draft.finish.stage store result score #rc_delete_endpoint kbt.settings run data get storage kbt:routes draft.finish.stage
execute if score #rc_delete_endpoint kbt.settings = #rc_delete_target kbt.settings run data remove storage kbt:routes draft.finish
execute if score #rc_delete_endpoint kbt.settings > #rc_delete_target kbt.settings run scoreboard players remove #rc_delete_endpoint kbt.settings 1
execute if data storage kbt:routes draft.finish.stage store result storage kbt:routes draft.finish.stage int 1 run scoreboard players get #rc_delete_endpoint kbt.settings

execute if score #rc_delete_count kbt.settings matches 0 run scoreboard players set #rc_delete_count kbt.settings 1
execute if score #rc_stage kbt.settings > #rc_delete_count kbt.settings run scoreboard players operation #rc_stage kbt.settings = #rc_delete_count kbt.settings
execute store result storage kbt:routes draft.stage int 1 run scoreboard players get #rc_stage kbt.settings
data modify storage kbt:routes draft.ready set value 0b
data remove storage kbt:routes draft.checkpoint_chain
data remove storage kbt:routes draft.checkpoint_regenerate
data remove storage kbt:route_edit selection
data remove storage kbt:route_runtime stage_delete
scoreboard players set #rc_preview_shift kbt.settings 0
scoreboard players set #rc_preview_append kbt.settings 0
function kbt:routes/creator/visuals/rebuild
scoreboard players operation #rc_show_all kbt.settings = #rc_delete_show_all kbt.settings
tellraw @s {"text":"Stage deleted with all its points Undo restores it; Save Route keeps the change","color":"aqua"}
function kbt:routes/creator/menu/stages
