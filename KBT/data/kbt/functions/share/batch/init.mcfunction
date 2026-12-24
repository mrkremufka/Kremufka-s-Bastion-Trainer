# Resume the current file after reload; completed batches never run again automatically.
function kbt:share/batch/plan_key
execute unless data storage kbt:route_batch state{done:1b} run data modify storage kbt:route_batch state.phase set value 0
execute unless data storage kbt:route_batch state{done:1b} run data modify storage kbt:route_batch state.active set value 1b
tag @a remove kbt.batch_owner
function kbt:share/batch/count
