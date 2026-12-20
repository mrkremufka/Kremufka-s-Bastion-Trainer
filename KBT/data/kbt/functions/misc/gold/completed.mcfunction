execute if data storage kbt:gold_backups session.remaining[0] run function kbt:misc/gold/next
execute unless data storage kbt:gold_backups session.remaining[0] unless score #rp_job kbt.settings matches 1.. run function kbt:misc/gold/completed_all
