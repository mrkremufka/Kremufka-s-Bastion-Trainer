execute if score #sh_draft_stored kbt.settings matches 1 run tellraw @s {"text":"Draft imported. Open Drafts in the matching creator to continue editing. It has not been added to saved routes or trials.","color":"green"}
execute unless score #sh_draft_stored kbt.settings matches 1 run tellraw @s {"text":"The draft slot became occupied during import. Existing drafts were kept; free a slot and try again.","color":"yellow"}
function kbt:share/import/cancel
