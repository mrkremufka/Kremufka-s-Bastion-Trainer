schedule clear kbt:share/batch/run
scoreboard players set #batch_ready_wait kbt.settings 0
function kbt:share/batch/init
data modify storage kbt:route_batch state set value {cursor:0,phase:0,result:-1,done:0b,active:1b}
schedule function kbt:share/batch/run 1t replace
tellraw @a {"text":"Batch import queued from the first file. Return to a Nether lobby to begin.","color":"aqua"}
