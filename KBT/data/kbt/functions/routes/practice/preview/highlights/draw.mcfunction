scoreboard players set #rp_hint_visible kbt.settings 1
execute unless data storage kbt:route_practice route{gold_backup:1b,gold_mode:0} if score @s kbt.rp_type matches 2..4 run function kbt:routes/practice/preview/highlights/check
execute unless data storage kbt:route_practice route{gold_backup:1b,gold_mode:0} if score @s kbt.rp_type matches 10..11 run function kbt:routes/practice/preview/highlights/check
execute unless data storage kbt:route_practice route{gold_backup:1b,gold_mode:0} if score @s kbt.rp_type matches 21 run function kbt:routes/practice/preview/highlights/check
execute unless data storage kbt:route_practice route{gold_backup:1b,gold_mode:0} if score @s kbt.rp_type matches 23 run function kbt:routes/practice/preview/highlights/check
execute if score #rp_hint_visible kbt.settings matches 1 run function kbt:routes/practice/preview/particle
