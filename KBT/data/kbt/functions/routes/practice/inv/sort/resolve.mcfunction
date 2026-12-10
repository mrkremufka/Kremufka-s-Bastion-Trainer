data remove storage kbt:route_inv target
execute if score #rp_active kbt.settings matches 1 if data storage kbt:route_practice route.start_inventory[0] run data modify storage kbt:route_inv target set from storage kbt:route_practice route
execute unless data storage kbt:route_inv target if data storage kbt:route_browser selected.start_inventory[0] run data modify storage kbt:route_inv target set from storage kbt:route_browser selected
execute unless data storage kbt:route_inv target if data storage kbt:route_practice route.start_inventory[0] run data modify storage kbt:route_inv target set from storage kbt:route_practice route
function kbt:routes/practice/inv/key_from_target
