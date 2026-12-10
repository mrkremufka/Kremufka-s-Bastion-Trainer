data remove storage kbt:route_inv found
data modify storage kbt:route_inv scan_queue set from storage kbt:route_inv overrides
data modify storage kbt:route_inv scan_result set value []
scoreboard players set #ri_matched kbt.settings 0
execute if data storage kbt:route_inv scan_queue[0] run function kbt:routes/practice/inv/scan_step
execute if score #ri_op kbt.settings matches 1 if score #ri_matched kbt.settings matches 0 run data modify storage kbt:route_inv scan_result append from storage kbt:route_inv write_entry
execute if score #ri_op kbt.settings matches 1..2 run data modify storage kbt:route_inv overrides set from storage kbt:route_inv scan_result
data remove storage kbt:route_inv scan_queue
data remove storage kbt:route_inv scan_result
data remove storage kbt:route_inv entry
data remove storage kbt:route_inv cmp
