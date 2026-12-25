scoreboard players set #rc_delete_ok kbt.settings 1
execute unless score @s kbt.creator matches 1 run scoreboard players set #rc_delete_ok kbt.settings 0
execute unless data storage kbt:routes draft{source:1} run scoreboard players set #rc_delete_ok kbt.settings 0
execute if data storage kbt:route_text pending run scoreboard players set #rc_delete_ok kbt.settings 0
execute if data storage kbt:route_move session run scoreboard players set #rc_delete_ok kbt.settings 0
execute if score #rp_job kbt.settings matches 1.. run scoreboard players set #rc_delete_ok kbt.settings 0
execute if score #ki_busy kbt.settings matches 1 run scoreboard players set #rc_delete_ok kbt.settings 0
execute if score #rc_generating kbt.settings matches 1 run scoreboard players set #rc_delete_ok kbt.settings 0
function kbt:routes/creator/stages/read
execute unless score #rc_stage kbt.settings matches 1.. run scoreboard players set #rc_delete_ok kbt.settings 0
execute unless score #rc_stage kbt.settings <= #rc_count kbt.settings run scoreboard players set #rc_delete_ok kbt.settings 0
execute if score #rc_delete_ok kbt.settings matches 1 run function kbt:routes/creator/stages/delete_begin
execute unless score #rc_delete_ok kbt.settings matches 1 run tellraw @s {"text":"Select a stage in the editor and finish or cancel any pending edit, import or generation before deleting it","color":"yellow"}
scoreboard players set @s kbt.rc_menu 0
