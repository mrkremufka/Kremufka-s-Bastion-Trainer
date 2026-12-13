data remove storage kbt:share draft_export
data remove storage kbt:share draft_compare
execute if score @s kbt.rc_menu matches 180 run data modify storage kbt:share draft_export set from storage kbt:route_runtime draft_choices[0]
execute if score @s kbt.rc_menu matches 181 run data modify storage kbt:share draft_export set from storage kbt:route_runtime draft_choices[1]
execute if score @s kbt.rc_menu matches 180 run data modify storage kbt:share draft_slot set from storage kbt:route_runtime draft_slots[0]
execute if score @s kbt.rc_menu matches 181 run data modify storage kbt:share draft_slot set from storage kbt:route_runtime draft_slots[1]
scoreboard players set @s kbt.rc_menu 0
scoreboard players enable @s kbt.rc_menu
function kbt:share/ready
scoreboard players set #sh_draft_changed kbt.settings 1
execute if data storage kbt:share draft_export run data modify storage kbt:share draft_compare set from storage kbt:share draft_export
execute if data storage kbt:share {draft_slot:0} if data storage kbt:routes draft.id store success score #sh_draft_changed kbt.settings run data modify storage kbt:share draft_compare set from storage kbt:routes draft
execute if data storage kbt:share {draft_slot:1} if data storage kbt:routes editor.backup_draft.id store success score #sh_draft_changed kbt.settings run data modify storage kbt:share draft_compare set from storage kbt:routes editor.backup_draft
execute if score #sh_draft_changed kbt.settings matches 1 run tellraw @s {"text":"The draft changed. Reopen Drafts and click Export Draft again.","color":"yellow"}
execute if score #sh_ready kbt.settings matches 1 if score #sh_draft_changed kbt.settings matches 0 if data storage kbt:share draft_export{source:1} unless data storage kbt:share draft_export.import_key if data storage kbt:share draft_export.recipe.seed run function kbt:share/draft/export_open
execute if score #sh_ready kbt.settings matches 1 if score #sh_draft_changed kbt.settings matches 0 unless data storage kbt:share draft_export.recipe.seed run tellraw @s {"text":"This draft has no generation data. Generate and bind its bastion before exporting.","color":"yellow"}
data remove storage kbt:share draft_export
data remove storage kbt:share draft_compare
data remove storage kbt:share draft_slot
