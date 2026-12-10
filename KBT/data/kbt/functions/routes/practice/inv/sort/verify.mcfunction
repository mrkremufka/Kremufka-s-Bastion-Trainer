scoreboard players set #ri_valid kbt.settings 1
data modify storage kbt:route_inv v_exp set from storage kbt:route_inv sort_default
data modify storage kbt:route_inv v_act set from entity @s Inventory
execute if data storage kbt:route_inv v_exp[0] run function kbt:routes/practice/inv/sort/verify_pass
execute if data storage kbt:route_inv v_act[0] run scoreboard players set #ri_valid kbt.settings 0
data remove storage kbt:route_inv v_exp
data remove storage kbt:route_inv v_act
data remove storage kbt:route_inv v_sig
data remove storage kbt:route_inv v_scan
data remove storage kbt:route_inv v_rest
data remove storage kbt:route_inv v_item
data remove storage kbt:route_inv v_probe
