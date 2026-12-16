scoreboard players set #ss_pending_owner_diff kbt.settings 1
execute if data storage kbt:savestate_library unsaved.owner run data modify storage kbt:savestate_library owner_probe set from storage kbt:savestate_library unsaved.owner
execute if data storage kbt:savestate_library unsaved.owner store success score #ss_pending_owner_diff kbt.settings run data modify storage kbt:savestate_library owner_probe set from entity @s UUID
