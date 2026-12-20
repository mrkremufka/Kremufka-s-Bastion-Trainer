scoreboard players add #batch_cursor kbt.settings 1
execute store result storage kbt:route_batch state.cursor int 1 run scoreboard players get #batch_cursor kbt.settings
data modify storage kbt:route_batch state.phase set value 0
tag @s remove kbt.batch_owner
execute if score #batch_cursor kbt.settings >= #batch_count kbt.settings run function kbt:share/batch/done
