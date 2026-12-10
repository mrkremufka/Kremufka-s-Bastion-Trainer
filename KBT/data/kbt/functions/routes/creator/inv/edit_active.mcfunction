execute in minecraft:the_nether run forceload add 1004 -1007
scoreboard players set #rc_inv_ok kbt.settings 1
data remove storage kbt:loadouts runtime.items
execute if data storage kbt:routes draft.start_inventory[0] run data modify storage kbt:loadouts runtime.items set from storage kbt:routes draft.start_inventory
execute if data storage kbt:loadouts runtime.items in minecraft:the_nether unless block 1004 255 -1007 minecraft:air run scoreboard players set #rc_inv_ok kbt.settings 0
execute if score #rc_inv_ok kbt.settings matches 0 run tellraw @s {"text":"Loadout helper position is blocked Cannot edit Start Inventory","color":"red"}
execute if score #rc_inv_ok kbt.settings matches 1 run scoreboard players set @s kbt.rc_invedit 1
execute if score #rc_inv_ok kbt.settings matches 1 if data storage kbt:loadouts runtime.items in minecraft:the_nether if block 1004 255 -1007 minecraft:air run function kbt:loadout/restore
execute if score #rc_inv_ok kbt.settings matches 1 unless data storage kbt:loadouts runtime.items run clear @s
data remove storage kbt:loadouts runtime.items
execute if score #rc_inv_ok kbt.settings matches 1 run scoreboard players enable @s kbt.rc_menu
execute if score #rc_inv_ok kbt.settings matches 1 run tellraw @s [{"text":"Editing route Start Inventory in Creative. Arrange items then click: ","color":"aqua"},{"text":"[Save Start Inv] ","color":"green","bold":true,"clickEvent":{"action":"run_command","value":"/trigger kbt.rc_menu set 149"}},{"text":"[Cancel]","color":"red","clickEvent":{"action":"run_command","value":"/trigger kbt.rc_menu set 163"}}]
