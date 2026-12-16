function kbt:savestate/pending/check_owner
execute unless data storage kbt:savestate_library unsaved run tellraw @s {"text":"There is no temporary savestate to save.","color":"yellow"}
execute if data storage kbt:savestate_library unsaved unless score #ss_pending_owner_diff kbt.settings matches 0 run tellraw @s {"text":"Only the player who created this savestate can save or discard it.","color":"yellow"}
execute if score #ss_pending_owner_diff kbt.settings matches 0 if score @s kbt.ss_save matches 1 run function kbt:savestate/pending/save
execute if score #ss_pending_owner_diff kbt.settings matches 0 if score @s kbt.ss_save matches 2 unless score #ss_archive_job kbt.settings matches 1.. run function kbt:savestate/pending/discard
execute if score #ss_pending_owner_diff kbt.settings matches 0 if score @s kbt.ss_save matches 2 if score #ss_archive_job kbt.settings matches 1.. run tellraw @s {"text":"Wait for the current savestate transfer to finish.","color":"yellow"}
scoreboard players set @s kbt.ss_save 0
scoreboard players enable @s kbt.ss_save
