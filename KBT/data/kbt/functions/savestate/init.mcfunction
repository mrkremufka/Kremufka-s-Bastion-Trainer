scoreboard objectives add kbt.sh_wood minecraft.dropped:minecraft.wooden_shovel
scoreboard objectives add kbt.sh_stone minecraft.dropped:minecraft.stone_shovel
scoreboard objectives add kbt.sh_iron minecraft.dropped:minecraft.iron_shovel
scoreboard objectives add kbt.sh_gold minecraft.dropped:minecraft.golden_shovel
scoreboard objectives add kbt.sh_diamond minecraft.dropped:minecraft.diamond_shovel
scoreboard objectives add kbt.sh_nether minecraft.dropped:minecraft.netherite_shovel
scoreboard objectives add kbt.sa_wood minecraft.dropped:minecraft.wooden_axe
scoreboard objectives add kbt.sa_stone minecraft.dropped:minecraft.stone_axe
scoreboard objectives add kbt.sa_iron minecraft.dropped:minecraft.iron_axe
scoreboard objectives add kbt.sa_gold minecraft.dropped:minecraft.golden_axe
scoreboard objectives add kbt.sa_diamond minecraft.dropped:minecraft.diamond_axe
scoreboard objectives add kbt.sa_nether minecraft.dropped:minecraft.netherite_axe
execute in minecraft:the_nether run function kbt:savestate/cancel
data remove storage kbt:savestate current
data remove storage kbt:savestate draft
scoreboard objectives add kbt.ss_menu trigger
scoreboard objectives add kbt.ss_save trigger
data remove storage kbt:savestate_library unsaved
tag @a remove kbt.ss_unsaved
scoreboard objectives add kbt.ss_select dummy
scoreboard objectives add kbt.ss_rename dummy
scoreboard objectives add kbt.ss_cd dummy
scoreboard objectives add kbt.ss_page dummy
function kbt:savestate/archive/init
scoreboard players set #ss_lib_ready kbt.settings 1
function kbt:savestate/library/definitions
advancement revoke @a only kbt:savestate/save_start_click
scoreboard players set #ss_wait kbt.settings 0
scoreboard players set #ss_has_frozen kbt.settings 1
scoreboard players set #ss_has_cell kbt.settings 1
function kbt:savestate/reset_drops
scoreboard players set #ss_max_e kbt.settings 256
