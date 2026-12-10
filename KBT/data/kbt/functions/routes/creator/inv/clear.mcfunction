execute if score @s kbt.rc_invedit matches 1 run function kbt:routes/creator/inv/cancel_silent
execute if data storage kbt:routes draft.start_inventory[0] run function kbt:routes/creator/history/push
data remove storage kbt:routes draft.start_inventory
data modify storage kbt:routes draft.ready set value 0b
tellraw @s {"text":"Cleared route Start Inventory. Route will use players' normal loadouts.","color":"yellow"}
