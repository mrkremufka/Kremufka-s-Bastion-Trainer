tellraw @s {"text":"--- BIND SAVESTATE START ---","color":"aqua","bold":true}
scoreboard players set #rc_ss_shown kbt.settings 0
scoreboard players set #ss_slot kbt.settings 1
function kbt:routes/creator/savestate/show_next
execute if score #rc_ss_shown kbt.settings matches 0 run tellraw @s {"text":"No savestates found. Drop your savestate tool during General or Route Practice first.","color":"gray"}
execute if score #rc_ss_shown kbt.settings matches 1.. run tellraw @s {"text":"Click [Use] to load that savestate's blocks, start position, and piglin aggro as this route's starting state.","color":"gray"}
tellraw @s {"text":"[Back to Advanced]","color":"gray","clickEvent":{"action":"run_command","value":"/trigger kbt.rc_menu set 122"}}
