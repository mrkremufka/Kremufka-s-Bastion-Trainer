execute unless score @s kbt.rc_invedit matches 1 run tellraw @s {"text":"Not editing Start Inventory","color":"yellow"}
execute if score @s kbt.rc_invedit matches 1 run function kbt:routes/creator/inv/save_active
