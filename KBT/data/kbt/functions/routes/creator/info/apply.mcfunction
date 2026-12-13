execute if entity @s[nbt={SelectedItem:{id:"minecraft:writable_book",tag:{kbtRouteInfo:1b}}}] unless score #rp_job kbt.settings matches 1.. run function kbt:routes/creator/info/check
execute unless entity @s[nbt={SelectedItem:{id:"minecraft:writable_book",tag:{kbtRouteInfo:1b}}}] run tellraw @s {"text":"Hold the unsigned Route Info book in your main hand, then click Apply Info.","color":"yellow"}
