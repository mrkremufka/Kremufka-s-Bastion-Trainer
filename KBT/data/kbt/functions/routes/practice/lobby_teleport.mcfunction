execute if data storage kbt:route_practice route{gold_backup:1b} in minecraft:the_nether run tp @s -1000 129 -1000 0 0
execute unless data storage kbt:route_practice route{gold_backup:1b} if entity @s[tag=kbt.mv_context] in minecraft:the_nether run tp @s 1000 129 -1000 0 0
execute unless data storage kbt:route_practice route{gold_backup:1b} unless entity @s[tag=kbt.mv_context] in minecraft:the_nether run tp @s -1000 129 1001 0 0
