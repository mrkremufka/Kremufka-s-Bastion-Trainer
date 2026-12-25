data modify storage kbt:routes draft.checkpoint_chain set from storage kbt:route_edit pick_queue[0].element.stage
data remove storage kbt:routes draft.checkpoint_regenerate
execute if data storage kbt:route_edit pick_queue[0].element{regenerate:1b} run data modify storage kbt:routes draft.checkpoint_regenerate set value 1b
execute store result score #rc_checkpoint_stage kbt.settings run data get storage kbt:routes draft.checkpoint_chain
scoreboard players add #rc_checkpoint_stage kbt.settings 1
execute store result storage kbt:routes draft.stage int 1 run scoreboard players get #rc_checkpoint_stage kbt.settings
data remove storage kbt:route_edit selection
scoreboard players set #rc_preview_shift kbt.settings 0
scoreboard players set #rc_preview_append kbt.settings 0
function kbt:routes/creator/visuals/rebuild
function kbt:routes/creator/checkpoint/menu
