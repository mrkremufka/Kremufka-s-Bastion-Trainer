data remove storage kbt:route_info display_queue[0]
scoreboard players remove #ri_skip kbt.settings 1
execute if score #ri_skip kbt.settings matches 1.. if data storage kbt:route_info display_queue[0] run function kbt:route_browser/catalog/info/skip
