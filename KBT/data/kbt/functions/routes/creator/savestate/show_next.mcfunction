function kbt:savestate/library/lookup
execute if data storage kbt:savestate_library record.slot run function kbt:routes/creator/savestate/show_row
scoreboard players add #ss_slot kbt.settings 1
execute if score #ss_slot kbt.settings matches ..12 run function kbt:routes/creator/savestate/show_next
