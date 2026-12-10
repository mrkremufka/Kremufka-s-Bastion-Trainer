function kbt:savestate/rules_begin
scoreboard players set #ss_tile_load kbt.settings 0
function kbt:savestate/archive/tiles
function kbt:savestate/clear_helper_drops
function kbt:savestate/rules_end
function kbt:savestate/archive/unload
scoreboard players set #ss_archive_job kbt.settings 0
execute as @a[tag=kbt.ss_archive_user] at @s run function kbt:routes/creator/savestate/apply
function kbt:savestate/archive/finish
