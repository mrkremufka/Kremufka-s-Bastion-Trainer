data modify storage kbt:route_inv v_sig set from storage kbt:route_inv v_exp[0]
data remove storage kbt:route_inv v_sig.Slot
data remove storage kbt:route_inv v_sig.Count
scoreboard players set #ri_sig_sum kbt.settings 0
data modify storage kbt:route_inv v_scan set from storage kbt:route_inv v_exp
data modify storage kbt:route_inv v_rest set value []
execute if data storage kbt:route_inv v_scan[0] run function kbt:routes/practice/inv/sort/verify_scan
scoreboard players operation #ri_sig_a kbt.settings = #ri_sig_sum kbt.settings
data modify storage kbt:route_inv v_exp set from storage kbt:route_inv v_rest
scoreboard players set #ri_sig_sum kbt.settings 0
data modify storage kbt:route_inv v_scan set from storage kbt:route_inv v_act
data modify storage kbt:route_inv v_rest set value []
execute if data storage kbt:route_inv v_scan[0] run function kbt:routes/practice/inv/sort/verify_scan
scoreboard players operation #ri_sig_b kbt.settings = #ri_sig_sum kbt.settings
data modify storage kbt:route_inv v_act set from storage kbt:route_inv v_rest
execute unless score #ri_sig_a kbt.settings = #ri_sig_b kbt.settings run scoreboard players set #ri_valid kbt.settings 0
execute if score #ri_valid kbt.settings matches 1 if data storage kbt:route_inv v_exp[0] run function kbt:routes/practice/inv/sort/verify_pass
