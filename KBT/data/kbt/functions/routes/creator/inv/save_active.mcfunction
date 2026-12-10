clear @s minecraft:warped_fungus_on_a_stick{kbtRouteWand:1b}
clear @s minecraft:carrot_on_a_stick{kbtRouteWand:1b}
clear @s minecraft:snowball{kbtRouteControl:1}
clear @s minecraft:egg{kbtRouteControl:2}
clear @s minecraft:splash_potion{kbtRouteControl:3}
function kbt:routes/creator/history/push
data remove storage kbt:routes draft.start_inventory
execute if data entity @s Inventory[0] run data modify storage kbt:routes draft.start_inventory set from entity @s Inventory
data modify storage kbt:routes draft.ready set value 0b
scoreboard players set @s kbt.rc_invedit 0
clear @s
function kbt:routes/creator/give_wand
execute if data storage kbt:routes draft.start_inventory[0] run tellraw @s {"text":"Route Start Inventory saved to draft. Save the route to commit.","color":"green"}
execute unless data storage kbt:routes draft.start_inventory[0] run tellraw @s {"text":"Route Start Inventory cleared (empty inventory saved). Route will use normal loadouts.","color":"yellow"}
