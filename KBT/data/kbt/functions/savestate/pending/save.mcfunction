scoreboard players set #ss_pending_can_save kbt.settings 1
execute unless score #ss_lib_ready kbt.settings matches 1 run scoreboard players set #ss_pending_can_save kbt.settings 0
execute if score #ss_archive_job kbt.settings matches 1.. run scoreboard players set #ss_pending_can_save kbt.settings 0
execute if score #ss_wait kbt.settings matches 1 run scoreboard players set #ss_pending_can_save kbt.settings 0
scoreboard players set #ss_pending_slot kbt.settings -1
scoreboard players set #ss_pending_free kbt.settings 0
execute store result score #ss_pending_slot kbt.settings run data get storage kbt:savestate_library unsaved.slot
execute if data storage kbt:savestate_library free[0] store result score #ss_pending_free kbt.settings run data get storage kbt:savestate_library free[0]
execute unless score #ss_pending_slot kbt.settings matches 1..50 run scoreboard players set #ss_pending_can_save kbt.settings 0
execute unless score #ss_pending_slot kbt.settings = #ss_pending_free kbt.settings run scoreboard players set #ss_pending_can_save kbt.settings 0
execute if score #ss_pending_can_save kbt.settings matches 1 run function kbt:savestate/pending/save_ready
execute unless score #ss_pending_can_save kbt.settings matches 1 run tellraw @s {"text":"Cannot save this savestate right now. Finish the current operation and try Save again, or create a new savestate if its temporary slot changed.","color":"yellow"}
