execute as @a[scores={kbt.loadout=1..}] run function kbt:loadout/dispatch
execute if score #kbt_tick20 kbt.settings matches 0 run scoreboard players enable @a kbt.loadout
execute as @a[scores={kbt.el_edit=1,kbt.el_menu=1..2}] run function kbt:loadout/editor/dispatch
execute if score #kbt_tick20 kbt.settings matches 0 run scoreboard players enable @a[scores={kbt.el_edit=1}] kbt.el_menu
