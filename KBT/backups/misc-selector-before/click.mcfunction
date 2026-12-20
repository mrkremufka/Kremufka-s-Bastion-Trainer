data merge entity @s {Health:1024.0f,HurtTime:0s,Motion:[0.0d,0.0d,0.0d]}
scoreboard players set @e[type=minecraft:pufferfish,tag=kbt.misc_bastion_hitbox,tag=kbt.misc_selector] kbt.ui_cd 10
scoreboard players set #ui_cd_active kbt.settings 12
execute if entity @s[tag=kbt.misc_bridge] run scoreboard players set #misc_bastion kbt.settings 0
execute if entity @s[tag=kbt.misc_housing] run scoreboard players set #misc_bastion kbt.settings 2
execute if entity @s[tag=kbt.misc_stables] run scoreboard players set #misc_bastion kbt.settings 3
execute if entity @s[tag=kbt.misc_treasure] run scoreboard players set #misc_bastion kbt.settings 1
function kbt:misc/selector/render

execute store result storage kbt:misc bastion int 1 run scoreboard players get #misc_bastion kbt.settings
playsound minecraft:block.wooden_button.click_on master @a[distance=..8] ~ ~ ~ 0.5 1
