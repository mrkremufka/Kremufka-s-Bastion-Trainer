scoreboard players set #rc_show_valid kbt.settings 1
scoreboard players set #rc_show_id kbt.settings -1
execute store result score #rc_show_id kbt.settings run data get entity @s SelectedItem.tag.route_id
execute store result score #rc_show_draft kbt.settings run data get storage kbt:routes draft.id
execute unless score #rc_show_id kbt.settings = #rc_show_draft kbt.settings run scoreboard players set #rc_show_valid kbt.settings 0
data remove storage kbt:route_showcase generation
data modify storage kbt:route_showcase generation set from entity @s SelectedItem.tag.route_generation
scoreboard players set #rc_show_changed kbt.settings 1
execute if data storage kbt:route_showcase generation store success score #rc_show_changed kbt.settings run data modify storage kbt:route_showcase generation set from storage kbt:routes draft.generation
execute unless score #rc_show_changed kbt.settings matches 0 run scoreboard players set #rc_show_valid kbt.settings 0
execute store result score #rc_show_pages kbt.settings run data get entity @s SelectedItem.tag.pages
execute unless score #rc_show_pages kbt.settings matches 1 run scoreboard players set #rc_show_valid kbt.settings 0
scoreboard players set #rc_show_length kbt.settings -1
execute store result score #rc_show_length kbt.settings run data get entity @s SelectedItem.tag.pages[0]
execute unless score #rc_show_length kbt.settings matches 0..1024 run scoreboard players set #rc_show_valid kbt.settings 0
data remove storage kbt:route_showcase candidate
execute if score #rc_show_valid kbt.settings matches 1 if score #rc_show_length kbt.settings matches 1.. in minecraft:the_nether run function kbt:routes/creator/showcase/render
execute if score #rc_show_valid kbt.settings matches 1 run function kbt:routes/creator/showcase/commit
execute unless score #rc_show_valid kbt.settings matches 1 run tellraw @s {"text":"Use this draft's unsigned Showcase Link book, one page up to 1024 characters. Keep the valid link template and replace only its URL. The previous link was kept.","color":"red"}
