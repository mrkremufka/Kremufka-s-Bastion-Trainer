execute unless score #ss_lib_ready kbt.settings matches 1 run tellraw @s {"text":"Savestates are still loading.","color":"yellow"}
execute if score #ss_lib_ready kbt.settings matches 1 unless data storage kbt:savestate_library free[0] run tellraw @s {"text":"All 50 savestate slots are in use. Delete one in Save Start to make room.","color":"yellow"}
execute if score #ss_lib_ready kbt.settings matches 1 if data storage kbt:savestate_library free[0] run function kbt:savestate/save_check
