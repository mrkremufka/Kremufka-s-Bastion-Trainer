function kbt:savestate/library/lookup
execute if data storage kbt:savestate_library record.slot if score #ss_shown kbt.settings >= #ss_first kbt.settings if score #ss_shown kbt.settings < #ss_limit kbt.settings run function kbt:savestate/library/show_row
execute if data storage kbt:savestate_library record.slot run scoreboard players add #ss_shown kbt.settings 1
scoreboard players add #ss_slot kbt.settings 1
execute if score #ss_slot kbt.settings matches ..50 run function kbt:savestate/library/show_next
