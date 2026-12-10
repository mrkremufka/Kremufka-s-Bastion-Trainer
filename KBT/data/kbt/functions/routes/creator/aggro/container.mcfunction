scoreboard players set @s kbt.rc_chest 0
scoreboard players set @s kbt.rc_barrel 0
scoreboard players set @s kbt.rc_trapped 0
scoreboard players set @s kbt.rc_shulker 0
execute if entity @s[gamemode=creative,predicate=kbt:in_nether] at @s run function kbt:routes/creator/aggro/guarded
