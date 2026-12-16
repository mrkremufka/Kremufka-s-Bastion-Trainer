function kbt:savestate/pending/check_owner
scoreboard players set #ss_capture_allowed kbt.settings 1
execute if data storage kbt:savestate_library unsaved unless score #ss_pending_owner_diff kbt.settings matches 0 run scoreboard players set #ss_capture_allowed kbt.settings 0
execute if score #ss_capture_allowed kbt.settings matches 0 run tellraw @s {"text":"Another player has a temporary savestate awaiting Save or Discard.","color":"yellow"}
execute unless score #ss_lib_ready kbt.settings matches 1 run tellraw @s {"text":"Savestates are still loading.","color":"yellow"}
execute if score #ss_lib_ready kbt.settings matches 1 unless data storage kbt:savestate_library free[0] run tellraw @s {"text":"All 50 savestate slots are in use. Delete one in Save Start to make room.","color":"yellow"}
execute if score #ss_capture_allowed kbt.settings matches 1 if score #ss_lib_ready kbt.settings matches 1 if data storage kbt:savestate_library free[0] run function kbt:savestate/save_check
