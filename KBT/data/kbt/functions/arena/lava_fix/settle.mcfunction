# Final refresh runs after cleanup structures have been powered and loaded.
execute if score #lava_stage kbt.settings matches 2 run function kbt:arena/lava_fix/repair_heads
execute if score #lava_stage kbt.settings matches 2 run scoreboard players set #lava_stage kbt.settings 3
