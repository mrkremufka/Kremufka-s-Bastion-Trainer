scoreboard players set #rc_info_valid kbt.settings 1
scoreboard players set #rc_info_id kbt.settings -1
execute store result score #rc_info_id kbt.settings run data get entity @s SelectedItem.tag.route_id
execute store result score #rc_info_draft kbt.settings run data get storage kbt:routes draft.id
execute unless score #rc_info_id kbt.settings = #rc_info_draft kbt.settings run scoreboard players set #rc_info_valid kbt.settings 0
scoreboard players set #rc_info_pages kbt.settings 0
execute store result score #rc_info_pages kbt.settings run data get entity @s SelectedItem.tag.pages
execute unless score #rc_info_pages kbt.settings matches 1..100 run scoreboard players set #rc_info_valid kbt.settings 0
scoreboard players set #rc_info_total kbt.settings 0
data remove storage kbt:route_info candidate
data modify storage kbt:route_info candidate set from entity @s SelectedItem.tag.pages
data modify storage kbt:route_info check_queue set from storage kbt:route_info candidate
execute if score #rc_info_valid kbt.settings matches 1 if data storage kbt:route_info check_queue[0] run function kbt:routes/creator/info/check_page
execute if score #rc_info_valid kbt.settings matches 1 run function kbt:routes/creator/info/commit
execute unless score #rc_info_valid kbt.settings matches 1 run tellraw @s {"text":"Use this draft's Route Info book with 1..100 pages and up to 1024 characters per page. The previous info was kept.","color":"red"}
