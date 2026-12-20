# Resume the current file after reload; completed batches never run again automatically.
execute unless data storage kbt:route_batch {key:"kbt_v09_23"} run data modify storage kbt:route_batch state set value {cursor:0,phase:0,result:-1,done:0b}
data modify storage kbt:route_batch key set value "kbt_v09_23"
execute unless data storage kbt:route_batch state{done:1b} run data modify storage kbt:route_batch state.phase set value 0
execute unless data storage kbt:route_batch state{done:1b} run data modify storage kbt:route_batch state.active set value 1b
tag @a remove kbt.batch_owner
function kbt:share/batch/count
