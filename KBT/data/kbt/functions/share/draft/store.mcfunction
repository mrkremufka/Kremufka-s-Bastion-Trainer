data modify storage kbt:route_runtime write_record.ready set value 0b
data modify storage kbt:route_runtime write_record.generation set from storage kbt:routes meta.next_id
execute store result score #rc_next kbt.settings run data get storage kbt:routes meta.next_id
scoreboard players add #rc_next kbt.settings 1
execute store result storage kbt:routes meta.next_id int 1 run scoreboard players get #rc_next kbt.settings
execute if data storage kbt:route_runtime write_record{mode:"movement"} run scoreboard players operation #rc_next_movement kbt.settings = #sh_id kbt.settings
execute if data storage kbt:route_runtime write_record{mode:"movement"} run scoreboard players add #rc_next_movement kbt.settings 1
execute if data storage kbt:route_runtime write_record{mode:"movement"} store result storage kbt:routes meta.next_movement_id int 1 run scoreboard players get #rc_next_movement kbt.settings
execute if score #sh_draft_slot kbt.settings matches 0 run data modify storage kbt:routes draft set from storage kbt:route_runtime write_record
execute if score #sh_draft_slot kbt.settings matches 0 run data remove storage kbt:routes editor.history
execute if score #sh_draft_slot kbt.settings matches 0 run data remove storage kbt:routes editor.redo
execute if score #sh_draft_slot kbt.settings matches 1 run data modify storage kbt:routes editor.backup_draft set from storage kbt:route_runtime write_record
