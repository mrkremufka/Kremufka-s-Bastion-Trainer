execute if score @s kbt.rc_invedit matches 1 run tellraw @s {"text":"Cancelled Start Inventory edit.","color":"gray"}
execute if score @s kbt.rc_invedit matches 1 run function kbt:routes/creator/inv/cancel_silent
