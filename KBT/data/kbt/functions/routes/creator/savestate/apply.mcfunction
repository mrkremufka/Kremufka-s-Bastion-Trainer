data modify storage kbt:savestate_library archive_owner set from storage kbt:savestate_library pending.owner
execute store success score #ss_archive_owner_diff kbt.settings run data modify storage kbt:savestate_library archive_owner set from entity @s UUID
execute if score #ss_archive_owner_diff kbt.settings matches 0 if score @s kbt.creator matches 1 if entity @s[predicate=kbt:in_nether] in minecraft:the_nether run function kbt:routes/creator/savestate/apply_ready
