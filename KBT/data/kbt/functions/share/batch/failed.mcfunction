data modify storage kbt:route_batch state.active set value 0b
tellraw @s [{"text":"Batch import stopped at file index ","color":"red"},{"score":{"name":"#batch_cursor","objective":"kbt.settings"}},{"text":". Completed routes were kept. Check the import error above; /reload retries this file."}]
tag @s remove kbt.batch_owner
