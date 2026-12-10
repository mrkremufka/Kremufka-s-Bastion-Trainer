advancement revoke @s only kbt:routes/creative_aggro_hit
execute if score @s kbt.creator matches 1 if entity @s[gamemode=creative,predicate=kbt:in_nether] run function kbt:routes/creator/aggro/hit_active
