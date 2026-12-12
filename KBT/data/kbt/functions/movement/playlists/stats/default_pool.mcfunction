data modify storage kbt:movement_rank pool set value []
execute if score #mr_bastion kbt.settings matches 0 run data modify storage kbt:movement_rank pool set from storage kbt:movement_playlist pb_pools.b0
execute if score #mr_bastion kbt.settings matches 1 run data modify storage kbt:movement_rank pool set from storage kbt:movement_playlist pb_pools.b1
execute if score #mr_bastion kbt.settings matches 2 run data modify storage kbt:movement_rank pool set from storage kbt:movement_playlist pb_pools.b2
execute if score #mr_bastion kbt.settings matches 3 run data modify storage kbt:movement_rank pool set from storage kbt:movement_playlist pb_pools.b3
