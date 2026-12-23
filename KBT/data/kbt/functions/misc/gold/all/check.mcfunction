# A finish marker cannot complete this mode: every target must be broken and its gold picked up.
execute if score #rp_remaining kbt.settings matches 0 if score #rt_state kbt.settings matches 2 if score @s kbt.gb_picked >= #gb_gold_total kbt.settings run scoreboard players set #rp_advance kbt.settings 2
