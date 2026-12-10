data modify storage kbt:savestate current set from storage kbt:savestate_library pending
execute store result score #ss_slot kbt.settings run data get storage kbt:savestate current.slot
function kbt:savestate/library/definition
function kbt:savestate/rules_begin
execute as @e[type=!minecraft:player,x=936,y=128,z=936,dx=127,dy=127,dz=127] run function kbt:savestate/discard_entity
execute if data storage kbt:savestate current{full:0b} run scoreboard players operation #ss_prev_rf kbt.settings = #run_floor kbt.settings
execute if data storage kbt:savestate current{full:0b} store result score #run_floor kbt.settings run data get storage kbt:savestate current.floor
execute if data storage kbt:savestate current{full:0b} run scoreboard players set #arena_floor_dirty kbt.settings 1
execute if data storage kbt:savestate current{full:0b} run scoreboard players set #arena_outer_dirty kbt.settings 1
execute if data storage kbt:savestate current{full:0b} run scoreboard players set #arena_high_dirty kbt.settings 1
execute if data storage kbt:savestate current{full:0b} run function kbt:arena/floor
execute if data storage kbt:savestate current{full:0b} run scoreboard players operation #run_floor kbt.settings = #ss_prev_rf kbt.settings
execute if data storage kbt:savestate current{full:0b} run function kbt:arena/reset_outer
execute if data storage kbt:savestate current{full:0b} run function kbt:arena/reset_high
execute if data storage kbt:savestate current{full:0b} unless score #arena_fire_dirty kbt.settings matches 0 run fill 936 129 936 1063 129 1063 air replace #kbt:arena/fire
scoreboard players set #ss_tile_load kbt.settings 1
execute if data storage kbt:savestate current{full:0b} positioned 936 128 936 run function kbt:savestate/tiles/fast_a
execute unless data storage kbt:savestate current{full:0b} positioned 936 128 936 run function kbt:savestate/tiles/a
scoreboard players set #ss_action kbt.settings 1
function kbt:savestate/entities
function kbt:savestate/clear_restore_drops
scoreboard players operation #ss_max_e kbt.settings > #ss_n kbt.settings
scoreboard players set #ss_action kbt.settings 2
function kbt:savestate/entities
scoreboard players set #ss_has_frozen kbt.settings 0
tag @e[x=936,y=128,z=936,dx=127,dy=127,dz=127,tag=kbt.ss_frozen] remove kbt.ss_frozen
tag @e[x=936,y=128,z=936,dx=127,dy=127,dz=127,tag=kbt.ss_gravity] remove kbt.ss_gravity
tag @e[x=936,y=128,z=936,dx=127,dy=127,dz=127,tag=kbt.ss_invulnerable] remove kbt.ss_invulnerable
execute as @e[type=minecraft:magma_cube,x=936,y=128,z=936,dx=127,dy=127,dz=127] run tag @s add bastion_mob
execute as @e[tag=bastion_mob,type=!minecraft:player,x=936,y=128,z=936,dx=127,dy=127,dz=127] run data merge entity @s {NoAI:1b,Silent:1b,Motion:[0.0d,0.0d,0.0d]}
kill @e[type=!minecraft:player,type=!minecraft:item,tag=!bastion_mob,x=936,y=128,z=936,dx=127,dy=127,dz=127]
function kbt:savestate/rules_end
function kbt:arena/invalidate
execute if data storage kbt:savestate current{full:0b} run scoreboard players set #arena_outer_dirty kbt.settings 0
execute if data storage kbt:savestate current{full:0b} run scoreboard players set #arena_high_dirty kbt.settings 0
execute if data storage kbt:savestate current{full:0b} store result score #arena_built_floor kbt.settings run data get storage kbt:savestate current.floor
execute if data storage kbt:savestate current.run_type store result score #run_type kbt.settings run data get storage kbt:savestate current.run_type
execute if data storage kbt:savestate current.run_floor store result score #run_floor kbt.settings run data get storage kbt:savestate current.run_floor
scoreboard players operation #arena_type kbt.settings = #run_type kbt.settings
scoreboard players set #arena_ready kbt.settings 1
execute if data storage kbt:savestate current.recipe run data modify storage kbt:share arena set from storage kbt:savestate current.recipe
execute unless data storage kbt:savestate current.recipe if data storage kbt:routes draft.recipe run data modify storage kbt:share arena set from storage kbt:routes draft.recipe
function kbt:routes/creator/history/push
execute if data storage kbt:savestate current.run_type run data modify storage kbt:routes draft.bastion set from storage kbt:savestate current.run_type
summon minecraft:armor_stand 1000 250 1000 {Tags:["kbt.rc_ss_start"],Invisible:1b,Marker:1b,NoGravity:1b,Invulnerable:1b}
data modify entity @e[type=minecraft:armor_stand,tag=kbt.rc_ss_start,limit=1] Pos set from storage kbt:savestate current.pos
data modify entity @e[type=minecraft:armor_stand,tag=kbt.rc_ss_start,limit=1] Rotation set from storage kbt:savestate current.rotation
tp @s @e[type=minecraft:armor_stand,tag=kbt.rc_ss_start,limit=1]
kill @e[type=minecraft:armor_stand,tag=kbt.rc_ss_start]
data modify storage kbt:route_runtime element set value {type:1,stage:1,pos:[0.0d,0.0d,0.0d]}
function kbt:routes/creator/points/capture
data modify storage kbt:route_runtime element.rotation set from storage kbt:savestate current.rotation
data modify storage kbt:route_runtime element.captured_world_pos set from storage kbt:savestate current.pos
data modify storage kbt:routes draft.start set from storage kbt:route_runtime element
data remove storage kbt:routes draft.start_inventory
execute if data storage kbt:savestate current.inventory[0] run data modify storage kbt:routes draft.start_inventory set from storage kbt:savestate current.inventory
data modify storage kbt:routes draft.savestate_start set value 1b
data remove storage kbt:routes draft.start_items
function kbt:routes/practice/items/capture
execute if data storage kbt:route_items captured[0] run data modify storage kbt:routes draft.start_items set from storage kbt:route_items captured
execute as @e[type=minecraft:item,x=936,y=128,z=936,dx=127,dy=127,dz=127] run tag @s add kbt.rp_saved_item
execute as @e[type=minecraft:item,tag=kbt.rp_saved_item,x=936,y=128,z=936,dx=127,dy=127,dz=127] run data merge entity @s {NoGravity:1b,Invulnerable:1b,Age:-32768s,PickupDelay:32767s,Motion:[0.0d,0.0d,0.0d]}
function kbt:routes/practice/mobs/capture
data modify storage kbt:routes draft.mobs set from storage kbt:route_mobs captured
scoreboard players set #rc_mob_total kbt.settings 0
execute store result score #rc_mob_total kbt.settings run data get storage kbt:route_mobs captured
scoreboard players set #rc_item_total kbt.settings 0
execute store result score #rc_item_total kbt.settings run data get storage kbt:route_items captured
scoreboard players set #rc_aggro_total kbt.settings 0
execute as @e[type=minecraft:piglin,tag=bastion_mob,x=936,y=128,z=936,dx=127,dy=127,dz=127,nbt={Brain:{memories:{"minecraft:angry_at":{}}}}] run scoreboard players add #rc_aggro_total kbt.settings 1
execute unless data storage kbt:routes draft.start_inventory[0] run tellraw @s [{"text":"Binding savestate start (","color":"aqua"},{"score":{"name":"#rc_mob_total","objective":"kbt.settings"},"color":"gold"},{"text":" mobs, ","color":"aqua"},{"score":{"name":"#rc_aggro_total","objective":"kbt.settings"},"color":"red"},{"text":" angry piglins, ","color":"aqua"},{"score":{"name":"#rc_item_total","objective":"kbt.settings"},"color":"yellow"},{"text":" ground items)","color":"aqua"}]
execute if data storage kbt:routes draft.start_inventory[0] run tellraw @s [{"text":"Binding savestate start (","color":"aqua"},{"score":{"name":"#rc_mob_total","objective":"kbt.settings"},"color":"gold"},{"text":" mobs, ","color":"aqua"},{"score":{"name":"#rc_aggro_total","objective":"kbt.settings"},"color":"red"},{"text":" angry piglins, ","color":"aqua"},{"score":{"name":"#rc_item_total","objective":"kbt.settings"},"color":"yellow"},{"text":" ground items, ","color":"aqua"},{"text":"start inventory captured","color":"green"},{"text":")","color":"aqua"}]
data modify storage kbt:route_practice candidate set from storage kbt:routes draft
execute store result score #rp_id kbt.settings run data get storage kbt:routes draft.id
scoreboard players set #rp_items_captured kbt.settings 1
scoreboard players set #rp_request kbt.settings 1
scoreboard players set #rp_restart kbt.settings 0
function kbt:routes/practice/job/begin
