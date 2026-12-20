tellraw @s {"text":"Route imported Find it in Imported routes / trials","color":"green"}
execute if entity @s[tag=kbt.batch_owner] if data storage kbt:route_batch state{active:1b} run data modify storage kbt:route_batch state.result set value 1
function kbt:share/import/cancel
