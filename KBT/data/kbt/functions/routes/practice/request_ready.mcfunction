execute if score #rp_job kbt.settings matches 1.. run tellraw @s {"text":"Layout copy is in progress; please wait","color":"yellow"}
execute unless score #rp_job kbt.settings matches 1.. if score @s kbt.edit matches 1..3 run tellraw @s {"text":"Save your loadout first","color":"red"}
execute unless entity @s[predicate=kbt:in_nether] run tellraw @s {"text":"Start Route Practice from the Nether","color":"red"}
execute if score #rc_generating kbt.settings matches 1 run tellraw @s {"text":"Wait for Create Route to finish","color":"yellow"}
scoreboard players set #ss_start_handled kbt.settings 0
execute if score #rp_request kbt.settings matches 2 unless score #rc_target kbt.settings matches 2000001..2000014 if score @s kbt.ss_select matches 1.. at @s run function kbt:savestate/library/start_route
execute unless score #ss_start_handled kbt.settings matches 1 unless score #rc_generating kbt.settings matches 1 unless score #rp_job kbt.settings matches 1.. unless score @s kbt.edit matches 1..3 if entity @s[predicate=kbt:in_nether,scores={kbt.hp=1..}] at @s run function kbt:routes/practice/lookup
