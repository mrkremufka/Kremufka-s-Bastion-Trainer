execute if score #kbt_tick100 kbt.settings matches 0 as @e[type=minecraft:pufferfish,tag=kbt.misc_selector] run data merge entity @s {Air:300s,PuffState:0,Health:1024.0f}
execute if score #kbt_tick20 kbt.settings matches 0 positioned -997.75 131 -997.25 if entity @a[distance=..32] run function kbt:misc/selector/check
# Also detect hits after the advancement callback, once HurtTime is available.
execute as @e[type=minecraft:pufferfish,tag=kbt.misc_selector,tag=kbt.misc_bastion_hitbox,scores={kbt.ui_cd=0},nbt=!{HurtTime:0s}] at @s run function kbt:misc/selector/click
execute unless score #misc_shown_type kbt.settings = #misc_bastion kbt.settings if entity @e[type=minecraft:armor_stand,tag=kbt.misc_selector] run function kbt:misc/selector/render
