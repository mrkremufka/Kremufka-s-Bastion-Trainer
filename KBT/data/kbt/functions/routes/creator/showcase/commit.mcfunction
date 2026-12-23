function kbt:routes/creator/history/push
data remove storage kbt:routes draft.showcase
data remove storage kbt:routes draft.showcase_json
execute if score #rc_show_length kbt.settings matches 1.. run data modify storage kbt:routes draft.showcase_json set from storage kbt:route_showcase candidate
data modify storage kbt:routes draft.ready set value 0b
execute store result score #rc_target kbt.settings run data get storage kbt:routes draft.id
scoreboard players set #rc_catalog_op kbt.settings 5
function kbt:routes/creator/catalog/scan_begin
scoreboard players set #rc_show_saved kbt.settings 0
execute if score #rc_protected kbt.settings matches 0 if data storage kbt:route_runtime found{source:1} run data modify storage kbt:routes records set from storage kbt:route_runtime catalog_result
execute if score #rc_protected kbt.settings matches 0 if data storage kbt:route_runtime found{source:1} run scoreboard players set #rc_show_saved kbt.settings 1
execute if score #rc_show_saved kbt.settings matches 1 run function kbt:routes/catalog_changed
execute if score #rc_show_saved kbt.settings matches 1 run tellraw @s {"text":"Showcase link saved. Other route edits still require Save Route.","color":"green"}
execute unless score #rc_show_saved kbt.settings matches 1 run tellraw @s {"text":"Showcase link updated. Use Save Route to save this new route.","color":"green"}
clear @s minecraft:writable_book{kbtRouteShowcase:1b}
function kbt:routes/creator/menu/settings
