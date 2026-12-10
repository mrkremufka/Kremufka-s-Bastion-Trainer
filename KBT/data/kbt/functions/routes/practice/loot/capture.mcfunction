tp @e[type=minecraft:armor_stand,tag=kbt.rp_loot_cursor,limit=1] ~ ~ ~
scoreboard players set #rl_keep_chest kbt.settings 0
execute if data storage kbt:route_practice route{savestate_start:1b} unless data block ~ ~ ~ LootTable run scoreboard players set #rl_keep_chest kbt.settings 1
execute if score #rl_keep_chest kbt.settings matches 0 run data modify storage kbt:route_loot entry set value {pos:[],table:"minecraft:chests/bastion_other"}
execute if score #rl_keep_chest kbt.settings matches 0 run data modify storage kbt:route_loot entry.pos set from entity @e[type=minecraft:armor_stand,tag=kbt.rp_loot_cursor,limit=1] Pos
execute if score #rl_keep_chest kbt.settings matches 0 if data block ~ ~ ~ LootTable run data modify storage kbt:route_loot entry.table set from block ~ ~ ~ LootTable
execute if score #rl_keep_chest kbt.settings matches 0 unless data block ~ ~ ~ LootTable run function kbt:routes/practice/loot/fallback
execute if score #rl_keep_chest kbt.settings matches 0 run data modify storage kbt:route_loot cache.chests append from storage kbt:route_loot entry
execute if score #rl_keep_chest kbt.settings matches 0 run function kbt:routes/practice/loot/write
