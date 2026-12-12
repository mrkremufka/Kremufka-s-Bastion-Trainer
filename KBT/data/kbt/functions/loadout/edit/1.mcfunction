function kbt:loadout/edit_begin
scoreboard players set @s kbt.edit 1
tellraw @s [{"text":"Editing ","color":"aqua"},{"nbt":"slots.slot1.name","storage":"kbt:loadouts","color":"aqua"},{"text":" Use creative to arrange the inventory you want to save","color":"aqua"}]
function kbt:loadout/save_prompt
