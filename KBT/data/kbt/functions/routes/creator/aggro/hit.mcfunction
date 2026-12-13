advancement revoke @s only kbt:routes/creative_aggro_hit
execute if score @s kbt.creator matches 1 if entity @s[gamemode=creative,predicate=kbt:in_nether] unless predicate kbt:routes/creator/combat_weapon run function kbt:routes/creator/aggro/hit_active
