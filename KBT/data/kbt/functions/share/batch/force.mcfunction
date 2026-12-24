# Explicit manual restart of the batch. Never reset a currently running importer.
scoreboard players set #batch_force_ok kbt.settings 1
execute if score #sh_work kbt.settings matches 1.. run scoreboard players set #batch_force_ok kbt.settings 0
execute if score #sh_booth kbt.settings matches 1.. run scoreboard players set #batch_force_ok kbt.settings 0
execute if score #rp_job kbt.settings matches 1.. run scoreboard players set #batch_force_ok kbt.settings 0
execute if score #rp_active kbt.settings matches 1.. run scoreboard players set #batch_force_ok kbt.settings 0
execute if score #rc_generating kbt.settings matches 1.. run scoreboard players set #batch_force_ok kbt.settings 0
execute if score #gp_loading kbt.settings matches 1.. run scoreboard players set #batch_force_ok kbt.settings 0
execute if score #ki_busy kbt.settings matches 1.. run scoreboard players set #batch_force_ok kbt.settings 0
execute if score #batch_force_ok kbt.settings matches 1 run function kbt:share/batch/force_ready
execute unless score #batch_force_ok kbt.settings matches 1 run tellraw @a {"text":"Finish the current training, copying or importing operation before forcing batch import.","color":"yellow"}
