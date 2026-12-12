data remove storage kbt:loadouts runtime.name
scoreboard players set #lo_name_length kbt.settings 0
execute if entity @s[nbt={SelectedItem:{id:"minecraft:writable_book",tag:{kbtLoadoutName:1b}}}] run data modify storage kbt:loadouts runtime.name set from entity @s SelectedItem.tag.pages[0]
execute if entity @s[nbt={SelectedItem:{id:"minecraft:written_book",tag:{kbtLoadoutName:1b}}}] run data modify storage kbt:loadouts runtime.name set from entity @s SelectedItem.tag.title
execute if data storage kbt:loadouts runtime.name store result score #lo_name_length kbt.settings run data get storage kbt:loadouts runtime.name
execute unless score #lo_name_length kbt.settings matches 1..64 run tellraw @s {"text":"Hold the name book with 1 to 64 characters on page 1.","color":"yellow"}
execute if score #lo_name_length kbt.settings matches 1..64 run function kbt:loadout/rename/commit
data remove storage kbt:loadouts runtime.name
