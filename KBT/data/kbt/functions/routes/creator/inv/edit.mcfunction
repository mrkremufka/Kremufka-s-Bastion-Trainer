execute if data storage kbt:routes draft{mode:"movement"} run tellraw @s {"text":"Start Inventory is only available for Bastion Routes","color":"yellow"}
execute unless data storage kbt:routes draft{mode:"movement"} run function kbt:routes/creator/inv/edit_active
