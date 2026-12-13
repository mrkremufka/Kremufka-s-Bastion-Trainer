scoreboard players set #sh_ok kbt.settings 1
scoreboard players set #sh_draft_slot kbt.settings -1
execute unless data storage kbt:routes editor.backup_draft.id run scoreboard players set #sh_draft_slot kbt.settings 1
execute unless data storage kbt:routes draft.id run scoreboard players set #sh_draft_slot kbt.settings 0
execute if score #sh_draft_slot kbt.settings matches -1 run tellraw @s {"text":"Both draft slots are occupied. Free a draft slot before importing; existing drafts were kept.","color":"yellow"}
execute if score #sh_draft_slot kbt.settings matches -1 run scoreboard players set #sh_ok kbt.settings 0
data modify storage kbt:route_practice candidate set from storage kbt:share payload.record
execute unless data storage kbt:route_practice candidate{schema:1,source:1} run scoreboard players set #sh_ok kbt.settings 0
execute unless data storage kbt:route_practice candidate.stages[0] run scoreboard players set #sh_ok kbt.settings 0
execute unless data storage kbt:route_practice candidate.anchor{dimension:"minecraft:the_nether",pos:[1000.0d,128.0d,1000.0d]} run scoreboard players set #sh_ok kbt.settings 0
execute if data storage kbt:route_practice candidate.mode unless data storage kbt:route_practice candidate{mode:"movement"} unless data storage kbt:route_practice candidate{mode:"route"} run scoreboard players set #sh_ok kbt.settings 0
scoreboard players set #rc_type_check kbt.settings -1
execute store result score #rc_type_check kbt.settings run data get storage kbt:route_practice candidate.bastion
execute unless score #rc_type_check kbt.settings matches 0..3 run scoreboard players set #sh_ok kbt.settings 0
execute unless data storage kbt:route_practice candidate.recipe.seed run scoreboard players set #sh_ok kbt.settings 0
execute if data storage kbt:route_practice candidate.recipe.seed run function kbt:share/import/validate_recipe
execute if score #sh_ok kbt.settings matches 1 run function kbt:share/draft/import
execute if score #sh_ok kbt.settings matches 0 run tellraw @s {"text":"Draft was not imported. Check the file and ensure a draft slot is free.","color":"red"}
execute if score #sh_ok kbt.settings matches 0 run function kbt:share/import/cancel
