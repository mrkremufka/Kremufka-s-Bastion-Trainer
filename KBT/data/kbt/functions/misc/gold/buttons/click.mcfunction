data merge entity @s {Health:1024.0f,HurtTime:0s,Motion:[0.0d,0.0d,0.0d]}
scoreboard players set @e[type=minecraft:pufferfish,tag=kbt.gb_buttons] kbt.ui_cd 10
execute if entity @s[tag=kbt.gb_learning] run scoreboard players set #gb_mode kbt.settings 0
execute if entity @s[tag=kbt.gb_practice] run scoreboard players set #gb_mode kbt.settings 1
execute if entity @s[tag=kbt.gb_learning] run data modify storage kbt:misc gold_mode set value "learning"
execute if entity @s[tag=kbt.gb_practice] run data modify storage kbt:misc gold_mode set value "practice"
function kbt:misc/gold/buttons/render
playsound minecraft:block.wooden_button.click_on master @a[distance=..8] ~ ~ ~ 0.5 1
