scoreboard players operation #ss_slot kbt.settings = @s kbt.rc_menu
scoreboard players remove #ss_slot kbt.settings 150
scoreboard players set @s kbt.rc_menu 0
function kbt:routes/creator/savestate/can_bind
execute if score #rc_ss_ok kbt.settings matches 1 run function kbt:savestate/library/lookup
execute if score #rc_ss_ok kbt.settings matches 1 unless data storage kbt:savestate_library record.slot run tellraw @s {"text":"That savestate slot is empty.","color":"yellow"}
execute if score #rc_ss_ok kbt.settings matches 1 if data storage kbt:savestate_library record.slot in minecraft:the_nether run function kbt:routes/creator/savestate/pick_ready
scoreboard players enable @s kbt.rc_menu
