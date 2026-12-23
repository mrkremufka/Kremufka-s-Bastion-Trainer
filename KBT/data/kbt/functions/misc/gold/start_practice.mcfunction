# The lobby button starts the combined run directly, using the current selectors.
scoreboard players operation @s kbt.gb_bastion = #misc_bastion kbt.settings
scoreboard players operation @s kbt.gb_mode = #gb_mode kbt.settings
scoreboard players set @s kbt.gb_pick 5
function kbt:misc/gold/pick_valid
scoreboard players set @s kbt.gb_pick 0
