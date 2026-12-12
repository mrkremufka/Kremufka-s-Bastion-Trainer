execute unless score @s kbt.lo_rename matches 1..3 run tellraw @s {"text":"Click Rename beside a loadout first.","color":"yellow"}
execute if score @s kbt.lo_rename matches 1..3 run function kbt:loadout/rename/read
