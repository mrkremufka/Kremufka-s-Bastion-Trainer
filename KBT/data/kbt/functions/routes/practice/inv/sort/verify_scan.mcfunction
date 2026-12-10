data modify storage kbt:route_inv v_item set from storage kbt:route_inv v_scan[0]
data remove storage kbt:route_inv v_scan[0]
data modify storage kbt:route_inv v_probe set from storage kbt:route_inv v_item
data remove storage kbt:route_inv v_probe.Slot
data remove storage kbt:route_inv v_probe.Count
execute store success score #ri_sig_diff kbt.settings run data modify storage kbt:route_inv v_probe set from storage kbt:route_inv v_sig
execute if score #ri_sig_diff kbt.settings matches 0 store result score #ri_one kbt.settings run data get storage kbt:route_inv v_item.Count
execute if score #ri_sig_diff kbt.settings matches 0 run scoreboard players operation #ri_sig_sum kbt.settings += #ri_one kbt.settings
execute unless score #ri_sig_diff kbt.settings matches 0 run data modify storage kbt:route_inv v_rest append from storage kbt:route_inv v_item
execute if data storage kbt:route_inv v_scan[0] run function kbt:routes/practice/inv/sort/verify_scan
