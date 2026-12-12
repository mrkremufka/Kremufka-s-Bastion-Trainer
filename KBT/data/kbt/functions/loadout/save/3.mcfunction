data modify storage kbt:loadouts slots.slot3.saved set value 1b
data modify storage kbt:loadouts slots.slot3.items set from entity @s Inventory
data remove storage kbt:loadouts slots.slot3.items[{tag:{kbt_menu:1b}}]
data remove storage kbt:loadouts slots.slot3.items[{tag:{kbtLoadoutName:1b}}]
tellraw @s [{"nbt":"slots.slot3.name","storage":"kbt:loadouts","color":"gold"},{"text":" saved","color":"gold"}]
function kbt:loadout/save_finish
