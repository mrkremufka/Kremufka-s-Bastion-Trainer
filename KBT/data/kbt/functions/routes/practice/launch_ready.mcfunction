difficulty easy
data modify storage kbt:route_practice stages set from storage kbt:route_practice route.stages
scoreboard players set #rp_stage kbt.settings 0
scoreboard players set #rp_phase kbt.settings 1
execute if data storage kbt:route_practice next_phase store result score #rp_phase kbt.settings run data get storage kbt:route_practice next_phase
data remove storage kbt:route_practice next_phase
scoreboard players set #rp_active kbt.settings 1
scoreboard players set #rp_particle kbt.settings 0
tag @a remove kbt.rp_runner
tag @s add kbt.rp_runner
tag @s add kbt.rp_context
tag @s remove kbt.mv_context
execute if data storage kbt:route_practice route{mode:"movement"} run tag @s add kbt.mv_context
data modify storage kbt:route_practice element set from storage kbt:route_practice route.start
function kbt:routes/practice/marker/spawn
data modify entity @e[type=minecraft:armor_stand,tag=kbt.rp_start_point,limit=1] Rotation set from storage kbt:route_practice route.start.rotation
tp @s @e[type=minecraft:armor_stand,tag=kbt.rp_start_point,limit=1]
data modify entity @e[type=minecraft:armor_stand,tag=kbt.rp_start_point,limit=1] ArmorItems set value [{},{},{},{}]
kill @e[type=minecraft:armor_stand,tag=kbt.rp_start_point]
gamemode survival @s
scoreboard players set #rp_no_time kbt.settings 0
execute in minecraft:the_nether at @s run function kbt:practice/extinguish
effect give @s minecraft:instant_health 1 10 true
function kbt:routes/practice/inv/apply
function kbt:arena/drop_cleanup/begin
function kbt:practice/clear_drops
function kbt:practice/movement/arm
execute store result score #run_type kbt.settings run data get storage kbt:route_practice route.bastion
scoreboard players operation #arena_type kbt.settings = #run_type kbt.settings
scoreboard players set #arena_ready kbt.settings 1
function kbt:routes/practice/phase/capture
execute if data storage kbt:route_practice route{practice_all:1b} run function kbt:misc/gold/all/arm
function kbt:routes/practice/stage/begin
execute if score #rp_active kbt.settings matches 1 run function kbt:routes/practice/hooks/start
execute if score #rp_active kbt.settings matches 1 if entity @s[tag=kbt.sj_practice] run function kbt:movement/specific/loop/menu
execute if score #rp_active kbt.settings matches 1 if score #mv_playlist kbt.settings matches 1 if data storage kbt:movement_playlist session{kind:"saved"} run function kbt:movement/playlists/loop/menu
execute if score #rp_active kbt.settings matches 1 if data storage kbt:route_practice route.start_inventory[0] run function kbt:routes/practice/inv/announce
