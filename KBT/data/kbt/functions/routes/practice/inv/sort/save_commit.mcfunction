data modify storage kbt:route_inv write_entry set value {}
data modify storage kbt:route_inv write_entry.key set from storage kbt:route_inv sort_key
data modify storage kbt:route_inv write_entry.owner set from entity @s UUID
data modify storage kbt:route_inv write_entry.source set from storage kbt:route_inv sort_default
data modify storage kbt:route_inv write_entry.items set from entity @s Inventory
data modify storage kbt:route_inv key set from storage kbt:route_inv sort_key
scoreboard players set #ri_op kbt.settings 1
function kbt:routes/practice/inv/scan
data remove storage kbt:route_inv write_entry
scoreboard players set @s kbt.ri_sort 0
clear @s
gamemode adventure @s
title @s actionbar {"text":""}
scoreboard players enable @s kbt.rp_action
execute if score #ri_sort_from_run kbt.settings matches 1 run tellraw @s [{"text":"Saved your hotbar for this route! ","color":"green"},{"text":"[Play Route]","color":"aqua","bold":true,"clickEvent":{"action":"run_command","value":"/trigger kbt.rp_action set 1"}}]
execute unless score #ri_sort_from_run kbt.settings matches 1 run tellraw @s {"text":"Saved your hotbar for this route!","color":"green"}
