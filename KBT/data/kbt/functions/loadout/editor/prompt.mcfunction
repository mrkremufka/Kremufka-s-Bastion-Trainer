scoreboard players enable @s kbt.el_menu
tellraw @s [{"text":"Editor Loadout: arrange your editor tools, inventory, armor and offhand. ","color":"aqua"},{"text":"[Save] ","color":"green","clickEvent":{"action":"run_command","value":"/trigger kbt.el_menu set 1"}},{"text":"[Cancel]","color":"red","clickEvent":{"action":"run_command","value":"/trigger kbt.el_menu set 2"}}]
