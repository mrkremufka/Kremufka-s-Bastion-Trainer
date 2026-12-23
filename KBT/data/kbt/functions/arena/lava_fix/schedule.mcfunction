function kbt:arena/lava_fix/cancel
scoreboard players operation #lava_shift kbt.settings = #lava_requested_shift kbt.settings
function kbt:arena/lava_fix/full/init
execute if score #lava_shift kbt.settings matches 3 in minecraft:the_nether positioned 991.5 130 991.5 rotated 0 0 run function kbt:arena/lava_fix/full/setup
execute if score #lava_shift kbt.settings matches 2 in minecraft:the_nether positioned 992.5 130 991.5 rotated 0 0 run function kbt:arena/lava_fix/full/setup
execute if score #lava_shift kbt.settings matches 1 in minecraft:the_nether positioned 992.5 130 992.5 rotated 0 0 run function kbt:arena/lava_fix/full/setup
execute unless score #lava_shift kbt.settings matches 1..3 in minecraft:the_nether positioned 1000.5 130 1000.5 rotated 0 0 run function kbt:arena/lava_fix/full/setup
execute if score #lava_shift kbt.settings matches 3 in minecraft:the_nether positioned 991 130 991 run function kbt:arena/lava_fix/capture_setup
execute if score #lava_shift kbt.settings matches 2 in minecraft:the_nether positioned 992 130 991 run function kbt:arena/lava_fix/capture_setup
execute if score #lava_shift kbt.settings matches 1 in minecraft:the_nether positioned 992 130 992 run function kbt:arena/lava_fix/capture_setup
execute unless score #lava_shift kbt.settings matches 1..3 in minecraft:the_nether positioned 1000 130 1000 run function kbt:arena/lava_fix/capture_setup
scoreboard players set #lava_stage kbt.settings 1
schedule function kbt:arena/lava_fix/activate 30t replace
schedule function kbt:arena/lava_fix/finish 34t replace
# Cleanup structures need time to load before client-side block refresh.
scoreboard players set #lava_wait kbt.settings 37
