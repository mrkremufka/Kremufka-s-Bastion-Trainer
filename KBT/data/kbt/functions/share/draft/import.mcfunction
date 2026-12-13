data modify storage kbt:share record set from storage kbt:route_practice candidate
data modify storage kbt:share record.ready set value 0b
data modify storage kbt:share record.layout set value {mode:"unbound"}
data remove storage kbt:share record.import_key
data remove storage kbt:share record.shared_import
data remove storage kbt:share record.share
data remove storage kbt:share record.visuals
scoreboard players set #sh_id kbt.settings 0
scoreboard players set #sh_draft_stored kbt.settings 0
data remove storage kbt:share old_layout
function kbt:share/import/new_id
execute if score #sh_id kbt.settings matches 1.. run function kbt:share/import/store
execute unless score #sh_id kbt.settings matches 1.. run tellraw @s {"text":"No free IDs available. Existing drafts were kept.","color":"red"}
execute unless score #sh_id kbt.settings matches 1.. run function kbt:share/import/cancel
