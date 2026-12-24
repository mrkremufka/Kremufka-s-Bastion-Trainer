data modify storage kbt:route_batch state.done set value 1b
data modify storage kbt:route_batch state.active set value 0b
tag @a remove kbt.batch_owner
tellraw @a [{"text":"Batch import completed: ","color":"green"},{"score":{"name":"#batch_count","objective":"kbt.settings"}},{"text":" files processed. Find them in Imported routes / trials."}]
