data modify storage kbt:route_showcase candidate set from entity @s SelectedItem.tag.pages[0]
setblock 1004 255 -1007 minecraft:oak_sign
data modify block 1004 255 -1007 Text1 set value '{"nbt":"candidate","storage":"kbt:route_showcase","interpret":true}'
execute if data block 1004 255 -1007 {Text1:'{"text":""}'} run scoreboard players set #rc_show_valid kbt.settings 0
execute if data block 1004 255 -1007 {Text1:'""'} run scoreboard players set #rc_show_valid kbt.settings 0
execute if score #rc_show_valid kbt.settings matches 1 run data modify storage kbt:route_showcase candidate set from block 1004 255 -1007 Text1
setblock 1004 255 -1007 minecraft:air
