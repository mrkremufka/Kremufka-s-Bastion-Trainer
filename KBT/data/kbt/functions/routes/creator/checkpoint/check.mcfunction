function kbt:routes/creator/stages/read
execute store result score #rc_chain kbt.settings run data get storage kbt:routes draft.checkpoint_chain
scoreboard players operation #rc_chain_next kbt.settings = #rc_chain kbt.settings
scoreboard players add #rc_chain_next kbt.settings 1
execute if score #rc_chain kbt.settings matches 1.. if score #rc_chain kbt.settings < #rc_count kbt.settings if score #rc_stage kbt.settings = #rc_chain kbt.settings run scoreboard players set #rc_checkpoint_ok kbt.settings 1
execute if score #rc_chain kbt.settings matches 1.. if score #rc_chain kbt.settings < #rc_count kbt.settings if score #rc_stage kbt.settings = #rc_chain_next kbt.settings run scoreboard players set #rc_checkpoint_ok kbt.settings 1
