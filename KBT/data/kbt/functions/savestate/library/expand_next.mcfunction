data modify storage kbt:savestate_library records append value {}
data modify storage kbt:savestate_library snapshots append value {}
scoreboard players add #ss_library_size kbt.settings 1
execute store result storage kbt:savestate_library new_slot int 1 run scoreboard players get #ss_library_size kbt.settings
data modify storage kbt:savestate_library free append from storage kbt:savestate_library new_slot
execute if score #ss_library_size kbt.settings matches ..49 run function kbt:savestate/library/expand_next
data remove storage kbt:savestate_library new_slot
