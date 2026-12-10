execute if score @s kbt.ss_menu matches 1..50 run scoreboard players operation #ss_slot kbt.settings = @s kbt.ss_menu
execute if score @s kbt.ss_menu matches 101..150 run scoreboard players operation #ss_slot kbt.settings = @s kbt.ss_menu
execute if score @s kbt.ss_menu matches 101..150 run scoreboard players remove #ss_slot kbt.settings 100
execute if score @s kbt.ss_menu matches 201..250 run scoreboard players operation #ss_slot kbt.settings = @s kbt.ss_menu
execute if score @s kbt.ss_menu matches 201..250 run scoreboard players remove #ss_slot kbt.settings 200
execute if score @s kbt.ss_menu matches 1..250 run function kbt:savestate/library/lookup
execute if score @s kbt.ss_menu matches 1..50 if data storage kbt:savestate_library record.slot run function kbt:savestate/library/toggle
execute if score @s kbt.ss_menu matches 101..150 if data storage kbt:savestate_library record.slot run function kbt:savestate/library/rename_start
execute if score @s kbt.ss_menu matches 201..250 if data storage kbt:savestate_library record.slot run function kbt:savestate/library/delete
execute if score @s kbt.ss_menu matches 61 run function kbt:savestate/library/rename_apply
execute if score @s kbt.ss_menu matches 62 run function kbt:savestate/library/rename_clear
execute if score @s kbt.ss_menu matches 1..50 run function kbt:savestate/library/show
execute if score @s kbt.ss_menu matches 201..250 run function kbt:savestate/library/show
execute if score @s kbt.ss_menu matches 64..65 run function kbt:savestate/library/page_change
