function kbt:savestate/library/lookup
execute if data storage kbt:savestate_library record.slot run scoreboard players add #ss_total kbt.settings 1
scoreboard players add #ss_slot kbt.settings 1
execute if score #ss_slot kbt.settings matches ..50 run function kbt:savestate/library/page_count_next
