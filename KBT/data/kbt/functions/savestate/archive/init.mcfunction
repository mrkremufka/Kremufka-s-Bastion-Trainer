scoreboard players set #ss_archive_step kbt.settings 0
execute if score #ss_archive_job kbt.settings matches 1.. run function kbt:savestate/archive/at_slot
function kbt:savestate/archive/finish
execute unless data storage kbt:savestate_library {archive_version:1} run function kbt:savestate/library/reset
data modify storage kbt:savestate_library archive_version set value 1
function kbt:savestate/library/expand
