data modify storage kbt:route_inv entry set from storage kbt:route_inv scan_queue[0]
data remove storage kbt:route_inv scan_queue[0]
data modify storage kbt:route_inv cmp set from storage kbt:route_inv entry.owner
execute store success score #ri_diff_o kbt.settings run data modify storage kbt:route_inv cmp set from entity @s UUID
data modify storage kbt:route_inv cmp set from storage kbt:route_inv entry.key
execute store success score #ri_diff_k kbt.settings run data modify storage kbt:route_inv cmp set from storage kbt:route_inv key
scoreboard players set #ri_hit kbt.settings 0
execute if score #ri_diff_o kbt.settings matches 0 if score #ri_diff_k kbt.settings matches 0 run scoreboard players set #ri_hit kbt.settings 1
execute if score #ri_hit kbt.settings matches 1 run scoreboard players set #ri_matched kbt.settings 1
execute if score #ri_hit kbt.settings matches 1 if score #ri_op kbt.settings matches 0 run data modify storage kbt:route_inv found set from storage kbt:route_inv entry
execute if score #ri_hit kbt.settings matches 1 if score #ri_op kbt.settings matches 1 run data modify storage kbt:route_inv scan_result append from storage kbt:route_inv write_entry
execute if score #ri_hit kbt.settings matches 0 if score #ri_op kbt.settings matches 1..2 run data modify storage kbt:route_inv scan_result append from storage kbt:route_inv entry
execute if data storage kbt:route_inv scan_queue[0] run function kbt:routes/practice/inv/scan_step
