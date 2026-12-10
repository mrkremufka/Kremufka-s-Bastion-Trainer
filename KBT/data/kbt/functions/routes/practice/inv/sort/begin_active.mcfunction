function kbt:routes/practice/inv/sort/resolve
execute unless data storage kbt:route_inv target.start_inventory[0] run tellraw @s {"text":"No route with a custom Start Inventory is active or selected","color":"yellow"}
execute if data storage kbt:route_inv target.start_inventory[0] run function kbt:routes/practice/inv/sort/begin_ready
