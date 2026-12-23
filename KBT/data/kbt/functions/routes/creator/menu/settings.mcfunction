scoreboard players enable @s kbt.rc_menu
function kbt:routes/creator/menu/difficulty_label
tellraw @s {"text":"--- ROUTE SETTINGS ---","color":"yellow","bold":true}
tellraw @s [{"text":"Route: ","color":"gray"},{"nbt":"draft.name","storage":"kbt:routes","color":"white"}]
tellraw @s [{"text":"Name: ","color":"gray"},{"text":"[Name Route] ","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger kbt.rc_menu set 32"}},{"text":"[Apply Name]","color":"green","clickEvent":{"action":"run_command","value":"/trigger kbt.rc_menu set 33"}}]
scoreboard players enable @s kbt.rc_info
tellraw @s [{"text":"Showcase: ","color":"gray"},{"text":"[Link Showcase] ","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger kbt.rc_info set 3"}},{"text":"[Apply Showcase]","color":"green","clickEvent":{"action":"run_command","value":"/trigger kbt.rc_info set 4"}}]
tellraw @s [{"text":"Info: ","color":"gray"},{"text":"[Write Info] ","color":"aqua","clickEvent":{"action":"run_command","value":"/trigger kbt.rc_info set 1"}},{"text":"[Apply Info]","color":"green","clickEvent":{"action":"run_command","value":"/trigger kbt.rc_info set 2"}},{"text":" (up to 100 book pages)","color":"gray"}]
tellraw @s [{"text":"Difficulty: ","color":"gray"},{"nbt":"editor_labels.difficulty","storage":"kbt:route_runtime","interpret":true},{"text":"  ","color":"gray"},{"text":"[Change]","color":"yellow","clickEvent":{"action":"run_command","value":"/trigger kbt.rc_menu set 16"},"hoverEvent":{"action":"show_text","contents":{"text":"Cycle Beginner, Intermediate and Advanced"}}}]
tellraw @s {"text":"[Back to Route Editor]","color":"gray","clickEvent":{"action":"run_command","value":"/trigger kbt.rc_menu set 8"}}

tellraw @s {"text":"[Bastion Generation]","color":"gold","clickEvent":{"action":"run_command","value":"/trigger kbt.rc_menu set 133"},"hoverEvent":{"action":"show_text","contents":{"text":"Change the saved bastion and its variants while keeping the route points"}}}
function kbt:routes/creator/chunkborders/option
