execute store result score #ss_library_size kbt.settings run data get storage kbt:savestate_library records
execute if score #ss_library_size kbt.settings matches ..49 run function kbt:savestate/library/expand_next
