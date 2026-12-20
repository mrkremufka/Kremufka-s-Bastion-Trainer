scoreboard players set #batch_result kbt.settings -1
execute store result score #batch_result kbt.settings run data get storage kbt:route_batch state.result
execute if score #batch_result kbt.settings matches 1..2 run function kbt:share/batch/advance
execute unless score #batch_result kbt.settings matches 1..2 run function kbt:share/batch/failed
