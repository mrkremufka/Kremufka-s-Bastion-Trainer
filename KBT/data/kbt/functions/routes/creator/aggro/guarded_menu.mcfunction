scoreboard players set @s kbt.rc_menu 0
execute if entity @s[predicate=kbt:in_nether] at @s run function kbt:routes/creator/aggro/guarded
execute if entity @s[predicate=kbt:in_nether] if score #rc_aggro_spread kbt.settings matches 0 run tellraw @s {"text":"No adult piglins within 16 blocks","color":"yellow"}
execute unless entity @s[predicate=kbt:in_nether] run tellraw @s {"text":"Stand in the Nether arena to aggro nearby piglins","color":"red"}
scoreboard players enable @s kbt.rc_menu
