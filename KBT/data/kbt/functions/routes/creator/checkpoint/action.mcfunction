scoreboard players set #rc_checkpoint_ok kbt.settings 0
execute if data storage kbt:routes draft.checkpoint_chain unless data storage kbt:route_text pending unless score #rp_job kbt.settings matches 1.. unless score #rc_generating kbt.settings matches 1 unless score #ki_busy kbt.settings matches 1 if entity @s[predicate=kbt:in_nether,scores={kbt.hp=1..}] run function kbt:routes/creator/checkpoint/check
execute if score #rc_checkpoint_ok kbt.settings matches 1 if score @s kbt.rc_menu matches 164 run function kbt:routes/creator/checkpoint/add
execute if score #rc_checkpoint_ok kbt.settings matches 1 if score @s kbt.rc_menu matches 165 run function kbt:routes/creator/checkpoint/done
execute unless score #rc_checkpoint_ok kbt.settings matches 1 run tellraw @s {"text":"Select the checkpoint with Edit again before adding more points","color":"yellow"}
scoreboard players set @s kbt.rc_menu 0
