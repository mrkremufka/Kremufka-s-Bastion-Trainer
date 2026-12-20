tag @a remove kbt.batch_owner
tag @s add kbt.batch_owner
data modify storage kbt:route_batch state.result set value -1
data modify storage kbt:route_batch state.phase set value 1
scoreboard players set #sh_same kbt.settings 0
tellraw @s [{"text":"Batch import: ","color":"aqua"},{"score":{"name":"#batch_cursor","objective":"kbt.settings"}},{"text":" / "},{"score":{"name":"#batch_count","objective":"kbt.settings"}}]
function kbt:share/import/booth
