scoreboard players set #mpl_import_callback kbt.settings 0
execute if score #mpl_import kbt.settings matches 1 run scoreboard players set #mpl_import_callback kbt.settings 1
execute if score #mpl_import_callback kbt.settings matches 1 run function kbt:movement/playlists/import/trial_done
execute unless score #mpl_import_callback kbt.settings matches 1 run function kbt:share/import/success_route
