data modify storage kbt:route_batch state.done set value 1b
data modify storage kbt:route_batch state.active set value 0b
tag @a remove kbt.batch_owner
tellraw @a {"text":"Batch import completed: 23 route files processed. Find them in Imported routes / trials.","color":"green"}
