execute store result score #rc_info_length kbt.settings run data get storage kbt:route_info check_queue[0]
execute if score #rc_info_length kbt.settings matches 1025.. run scoreboard players set #rc_info_valid kbt.settings 0
scoreboard players operation #rc_info_total kbt.settings += #rc_info_length kbt.settings
data remove storage kbt:route_info check_queue[0]
execute if score #rc_info_valid kbt.settings matches 1 if data storage kbt:route_info check_queue[0] run function kbt:routes/creator/info/check_page
