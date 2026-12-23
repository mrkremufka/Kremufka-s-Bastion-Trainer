data modify storage kbt:route_practice route set from storage kbt:route_practice job_record
execute if data storage kbt:route_practice route{gold_backup:1b} unless data storage kbt:route_practice route{practice_all:1b} run tellraw @s [{"text":"Backup: ","color":"gold"},{"storage":"kbt:route_practice","nbt":"route.name","color":"yellow"}]
scoreboard players set #ph_loop kbt.settings 0
scoreboard players set #rp_navigation kbt.settings 0
function kbt:routes/settings/capture_mode
execute if data storage kbt:route_practice route{gold_backup:1b} store result score #rp_run_mode kbt.settings run data get storage kbt:route_practice route.gold_mode
scoreboard players set #rp_run_warp kbt.settings 0
execute unless data storage kbt:route_practice route{mode:"movement"} if score #fake_warp kbt.settings matches 1..3 run scoreboard players operation #rp_run_warp kbt.settings = #fake_warp kbt.settings
difficulty easy
function kbt:routes/practice/mobs/restore
execute if data storage kbt:route_practice route.setup{ramparts_schema:1} run function kbt:routes/practice/ramparts/apply
execute unless data storage kbt:route_practice route{mode:"movement"} in minecraft:the_nether run function kbt:routes/practice/loot/prepare
data modify storage kbt:route_practice last_id set from storage kbt:route_practice route.id
scoreboard players set #rw_resume kbt.settings 1
function kbt:routes/practice/fake_warp/prepare
