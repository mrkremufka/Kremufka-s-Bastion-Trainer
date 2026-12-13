scoreboard players set #ri_owner_diff kbt.settings 1
execute if data storage kbt:route_info view.owner run data modify storage kbt:route_info owner_probe set from storage kbt:route_info view.owner
execute if data storage kbt:route_info view.owner store success score #ri_owner_diff kbt.settings run data modify storage kbt:route_info owner_probe set from entity @s UUID
execute if score #ri_owner_diff kbt.settings matches 0 if data storage kbt:route_info view.record.info[0] run function kbt:route_browser/catalog/info/navigate_valid
execute unless score #ri_owner_diff kbt.settings matches 0 run tellraw @s {"text":"Click [Info] on the route again to reopen its description.","color":"yellow"}
