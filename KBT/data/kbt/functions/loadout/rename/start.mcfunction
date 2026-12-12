function kbt:loadout/rename/clear
scoreboard players operation @s kbt.lo_rename = @s kbt.loadout
scoreboard players remove @s kbt.lo_rename 12
give @s minecraft:writable_book{kbtLoadoutName:1b,display:{Name:'{"text":"Loadout Name","color":"aqua","italic":false}'}} 1
tellraw @s {"text":"Enter the loadout name on page 1, click Done, then hold the book and click Apply Name.","color":"yellow","bold":true}
function kbt:loadout/rename/controls
