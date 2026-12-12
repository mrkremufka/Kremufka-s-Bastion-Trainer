execute if score @s kbt.lo_rename matches 1 run data modify storage kbt:loadouts slots.slot1.name set from storage kbt:loadouts runtime.name
execute if score @s kbt.lo_rename matches 2 run data modify storage kbt:loadouts slots.slot2.name set from storage kbt:loadouts runtime.name
execute if score @s kbt.lo_rename matches 3 run data modify storage kbt:loadouts slots.slot3.name set from storage kbt:loadouts runtime.name
tellraw @s [{"text":"Loadout renamed to: ","color":"aqua"},{"nbt":"runtime.name","storage":"kbt:loadouts","color":"gold"}]
function kbt:loadout/rename/clear
function kbt:loadout/menu
