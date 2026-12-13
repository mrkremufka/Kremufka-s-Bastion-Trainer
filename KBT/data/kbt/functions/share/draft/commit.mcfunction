scoreboard players set #sh_draft_stored kbt.settings 0
execute if score #sh_draft_slot kbt.settings matches 0 unless data storage kbt:routes draft.id run scoreboard players set #sh_draft_stored kbt.settings 1
execute if score #sh_draft_slot kbt.settings matches 1 unless data storage kbt:routes editor.backup_draft.id run scoreboard players set #sh_draft_stored kbt.settings 1
execute if score #sh_draft_stored kbt.settings matches 1 run function kbt:share/draft/store
