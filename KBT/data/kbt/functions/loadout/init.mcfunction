scoreboard objectives add kbt.loadout trigger
scoreboard objectives add kbt.edit dummy
scoreboard objectives add kbt.el_edit dummy
scoreboard objectives add kbt.el_menu trigger
scoreboard objectives add kbt.lo_rename dummy
execute unless data storage kbt:loadouts slots.slot1.name run data modify storage kbt:loadouts slots.slot1.name set value "Loadout 1"
execute unless data storage kbt:loadouts slots.slot2.name run data modify storage kbt:loadouts slots.slot2.name set value "Loadout 2"
execute unless data storage kbt:loadouts slots.slot3.name run data modify storage kbt:loadouts slots.slot3.name set value "Loadout 3"
execute in minecraft:the_nether run forceload add 1004 -1007
execute unless score #loadout kbt.settings matches 0..3 run scoreboard players set #loadout kbt.settings 0
execute unless score #reverse_pickaxe kbt.settings matches 0..1 run scoreboard players set #reverse_pickaxe kbt.settings 0
execute unless score #reverse_savestate kbt.settings matches 0..1 run scoreboard players set #reverse_savestate kbt.settings 0
execute unless score #savestate_tool kbt.settings matches 0..1 run scoreboard players set #savestate_tool kbt.settings 0
scoreboard players enable @a kbt.loadout
