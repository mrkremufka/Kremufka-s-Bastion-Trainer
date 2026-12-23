execute if score #lava_shift kbt.settings matches 3 in minecraft:the_nether positioned 991.5 130 991.5 rotated 0 0 run function kbt:arena/lava_fix/repair_aligned
execute if score #lava_shift kbt.settings matches 2 in minecraft:the_nether positioned 992.5 130 991.5 rotated 0 0 run function kbt:arena/lava_fix/repair_aligned
execute if score #lava_shift kbt.settings matches 1 in minecraft:the_nether positioned 992.5 130 992.5 rotated 0 0 run function kbt:arena/lava_fix/repair_aligned
execute unless score #lava_shift kbt.settings matches 1..3 in minecraft:the_nether positioned 1000.5 130 1000.5 rotated 0 0 run function kbt:arena/lava_fix/repair_aligned
