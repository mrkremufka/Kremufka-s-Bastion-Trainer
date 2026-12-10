title @s actionbar {"text":"Saving savestate","color":"aqua"}
data modify storage kbt:savestate draft set value {entities:[],scores:{},mode:0}
execute if entity @s[tag=kbt.rp_context] run data modify storage kbt:savestate draft.mode set value 1
data modify storage kbt:savestate draft.owner set from entity @s UUID
execute store result score #ss_slot kbt.settings run data get storage kbt:savestate_library free[0]
function kbt:savestate/library/definition
execute store result storage kbt:savestate draft.slot int 1 run scoreboard players get #ss_slot kbt.settings
execute store result storage kbt:savestate draft.difficulty int 1 run difficulty
execute store result storage kbt:savestate draft.run_type int 1 run scoreboard players get #run_type kbt.settings
execute store result storage kbt:savestate draft.run_floor int 1 run scoreboard players get #run_floor kbt.settings
execute if data storage kbt:share arena run data modify storage kbt:savestate draft.recipe set from storage kbt:share arena
data modify storage kbt:savestate draft.pos set from entity @s Pos
data modify storage kbt:savestate draft.rotation set from entity @s Rotation
data modify storage kbt:savestate draft.inventory set from entity @s Inventory
data modify storage kbt:savestate draft.health set from entity @s Health
data modify storage kbt:savestate draft.burning set value 0b
execute if predicate kbt:on_fire run data modify storage kbt:savestate draft.burning set value 1b
data modify storage kbt:savestate draft.context set from storage kbt:general_practice scenario
execute if entity @s[tag=kbt.rp_context] run data modify storage kbt:savestate draft.context set from storage kbt:route_practice route
data modify storage kbt:savestate draft.route set from storage kbt:route_practice
data modify storage kbt:savestate draft.timer set from storage kbt:route_timer
function kbt:savestate/capture_scores
function kbt:savestate/labels
scoreboard players set #ss_index kbt.settings 0
scoreboard players set #ss_action kbt.settings 0
execute as @e[type=!minecraft:player,x=936,y=128,z=936,dx=127,dy=127,dz=127] run function kbt:savestate/capture_entity
scoreboard players operation #ss_max_e kbt.settings > #ss_index kbt.settings
function kbt:savestate/rules_begin
scoreboard players set #ss_fast kbt.settings 0
execute if score #arena_built_floor kbt.settings matches 0..1 if score #arena_outer_dirty kbt.settings matches 0 if score #arena_high_dirty kbt.settings matches 0 if entity @s[x=960,y=128,z=960,dx=95,dy=79,dz=95] run scoreboard players set #ss_fast kbt.settings 1
execute unless entity @s[tag=kbt.rp_context] unless score @s kbt.gp_timer matches 1..2 run scoreboard players set #ss_fast kbt.settings 0
execute if score #ss_fast kbt.settings matches 1 run data modify storage kbt:savestate draft.full set value 0b
execute if score #ss_fast kbt.settings matches 1 store result storage kbt:savestate draft.floor int 1 run scoreboard players get #arena_built_floor kbt.settings
execute unless score #ss_fast kbt.settings matches 1 run data modify storage kbt:savestate draft.full set value 1b
scoreboard players set #ss_tile_load kbt.settings 0
execute if score #ss_fast kbt.settings matches 1 positioned 936 128 936 run function kbt:savestate/tiles/fast_a
execute unless score #ss_fast kbt.settings matches 1 positioned 936 128 936 run function kbt:savestate/tiles/a
function kbt:savestate/clear_restore_drops
function kbt:savestate/entities
function kbt:savestate/rules_end
data modify storage kbt:savestate current set from storage kbt:savestate draft
data remove storage kbt:savestate draft
data remove storage kbt:savestate entity
data remove storage kbt:savestate labels
data modify storage kbt:savestate_library pending set from storage kbt:savestate current
scoreboard players set #ss_archive_job kbt.settings 1
function kbt:savestate/archive/queue
