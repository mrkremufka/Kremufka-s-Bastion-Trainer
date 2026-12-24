# This loop is scheduled only by the explicit manual force function, not load/tick.
execute if score #batch_ready_wait kbt.settings matches 1.. run scoreboard players remove #batch_ready_wait kbt.settings 1
execute if data storage kbt:route_batch state{active:1b} in minecraft:the_nether run function kbt:share/batch/step
execute if data storage kbt:route_batch state{active:1b} run schedule function kbt:share/batch/run 1t replace
