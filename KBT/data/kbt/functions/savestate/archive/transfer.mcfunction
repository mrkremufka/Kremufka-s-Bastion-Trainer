scoreboard players operation #ss_slot kbt.settings = #ss_archive_slot kbt.settings
function kbt:savestate/library/definition
execute if score #ss_archive_job kbt.settings matches 1 run function kbt:savestate/archive/write
execute if score #ss_archive_job kbt.settings matches 2 unless block ~-4 ~ ~ minecraft:bedrock run function kbt:savestate/archive/failed
execute if score #ss_archive_job kbt.settings matches 2 run function kbt:savestate/archive/read
execute if score #ss_archive_job kbt.settings matches 3 unless block ~-4 ~ ~ minecraft:bedrock run function kbt:savestate/archive/failed
execute if score #ss_archive_job kbt.settings matches 3 run function kbt:savestate/archive/read_route_start
