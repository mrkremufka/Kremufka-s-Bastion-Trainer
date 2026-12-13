function kbt:routes/creator/history/push
data modify storage kbt:routes draft.info set from storage kbt:route_info candidate
execute if score #rc_info_total kbt.settings matches 0 run data modify storage kbt:routes draft.info set value []
data modify storage kbt:routes draft.ready set value 0b
execute store result score #rc_target kbt.settings run data get storage kbt:routes draft.id
scoreboard players set #rc_catalog_op kbt.settings 4
function kbt:routes/creator/catalog/scan_begin
scoreboard players set #rc_info_saved kbt.settings 0
execute if score #rc_protected kbt.settings matches 0 if data storage kbt:route_runtime found{source:1} run data modify storage kbt:routes records set from storage kbt:route_runtime catalog_result
execute if score #rc_protected kbt.settings matches 0 if data storage kbt:route_runtime found{source:1} run scoreboard players set #rc_info_saved kbt.settings 1
execute if score #rc_info_saved kbt.settings matches 1 run function kbt:routes/catalog_changed
execute if score #rc_info_saved kbt.settings matches 1 run tellraw @s {"text":"Route info saved. Other route edits still require Save Route.","color":"green"}
execute unless score #rc_info_saved kbt.settings matches 1 run tellraw @s {"text":"Route info updated. Use Save Route to save this new route.","color":"green"}
clear @s minecraft:writable_book{kbtRouteInfo:1b}
function kbt:routes/creator/menu/settings
