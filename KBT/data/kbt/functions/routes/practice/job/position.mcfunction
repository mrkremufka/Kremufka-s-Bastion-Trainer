scoreboard players operation #rp_slot_x kbt.settings = #rp_id kbt.settings
execute if score #rp_job kbt.settings matches 2 if data storage kbt:route_practice job_record{gold_backup:1b} store result score #rp_slot_x kbt.settings run data get storage kbt:route_practice job_record.layout.snapshot_id
scoreboard players set #rp_stride kbt.settings 320
scoreboard players operation #rp_slot_x kbt.settings *= #rp_stride kbt.settings
scoreboard players add #rp_slot_x kbt.settings 200000
execute if score #rp_bank kbt.settings matches 1 run scoreboard players add #rp_slot_x kbt.settings 160
execute in minecraft:the_nether run summon minecraft:armor_stand 1000 128 1000 {Tags:["kbt.rp_snapshot"],Invisible:1b,Marker:1b,NoGravity:1b,Invulnerable:1b,Silent:1b}
data modify storage kbt:route_practice snapshot_pos set value [200000.0d,128.0d,200000.0d]
# New saves use a separate Z plane so reusing archived custom IDs cannot overwrite backups.
execute if score #rp_job kbt.settings matches 1 run data modify storage kbt:route_practice snapshot_pos[2] set value 200512.0d
execute if score #rp_job kbt.settings matches 1 if data storage kbt:gold_backups snapshot_write_z run data modify storage kbt:route_practice snapshot_pos[2] set from storage kbt:gold_backups snapshot_write_z
execute if score #rp_job kbt.settings matches 2 if data storage kbt:route_practice job_record.layout.snapshot_z run data modify storage kbt:route_practice snapshot_pos[2] set from storage kbt:route_practice job_record.layout.snapshot_z
execute store result storage kbt:route_practice snapshot_pos[0] double 1 run scoreboard players get #rp_slot_x kbt.settings
execute as @e[type=minecraft:armor_stand,tag=kbt.rp_snapshot,limit=1] run function kbt:routes/practice/job/position_entity
