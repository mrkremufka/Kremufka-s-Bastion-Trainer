function kbt:share/ready
execute unless score #sh_ready kbt.settings matches 1 run scoreboard players set #batch_ready_wait kbt.settings 20
execute if score #sh_ready kbt.settings matches 1 run function kbt:share/batch/begin_ready
