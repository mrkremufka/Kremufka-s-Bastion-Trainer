scoreboard players set #rc_show_book kbt.settings 0
execute if entity @s[nbt={SelectedItem:{id:"minecraft:writable_book",tag:{kbtRouteShowcase:1b}}}] run scoreboard players set #rc_show_book kbt.settings 1
execute if score #rc_show_book kbt.settings matches 1 unless score #rp_job kbt.settings matches 1.. run function kbt:routes/creator/showcase/check
execute unless score #rc_show_book kbt.settings matches 1 run tellraw @s {"text":"Hold the unsigned Showcase Link book in your main hand, then click Apply Showcase.","color":"yellow"}
