scoreboard players enable @s kbt.rc_menu
execute unless data storage kbt:routes draft{checkpoint_regenerate:1b} run tellraw @s {"text":"--- CHECKPOINT ---","color":"light_purple","bold":true}
execute if data storage kbt:routes draft{checkpoint_regenerate:1b} run tellraw @s {"text":"--- NEW PHASE CHECKPOINT ---","color":"light_purple","bold":true}
tellraw @s [{"text":"Closes stage: ","color":"gray"},{"nbt":"draft.checkpoint_chain","storage":"kbt:routes","color":"light_purple"}]
tellraw @s [{"text":"[Add Point Here] ","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger kbt.rc_menu set 164"}},{"text":"[Done]","color":"green","clickEvent":{"action":"run_command","value":"/trigger kbt.rc_menu set 165"}}]
tellraw @s {"text":"Add more positions to this checkpoint Any position advances the same stage Changes are saved to the draft immediately; Undo removes the last added point","color":"gray"}
