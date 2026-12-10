function kbt:routes/practice/inv/sort/verify
execute if score #ri_valid kbt.settings matches 1 run function kbt:routes/practice/inv/sort/save_commit
execute unless score #ri_valid kbt.settings matches 1 run function kbt:routes/practice/inv/sort/save_reject
