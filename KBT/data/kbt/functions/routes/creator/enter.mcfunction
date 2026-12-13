execute if score #ss_wait kbt.settings matches 1 in minecraft:the_nether run function kbt:savestate/cancel
execute if score @s kbt.ri_sort matches 1 run function kbt:routes/practice/inv/sort/cancel_silent
function kbt:movement/playlist/cancel
execute if score #gp_loading kbt.settings matches 1.. run function kbt:practice/loading/cancel
function kbt:routes/practice/stop
tag @s remove kbt.rp_context
tag @s remove kbt.mv_context
schedule clear kbt:practice/generate
schedule clear kbt:arena/generate_selected
tag @s remove kbt.start_player
scoreboard players set @s kbt.run 0
function kbt:practice/clear_drops
execute if entity @s[gamemode=survival] run scoreboard players set @s kbt.rc_mode 0
execute if entity @s[gamemode=creative] run scoreboard players set @s kbt.rc_mode 1
execute if entity @s[gamemode=adventure] run scoreboard players set @s kbt.rc_mode 2
execute if entity @s[gamemode=spectator] run scoreboard players set @s kbt.rc_mode 3
scoreboard players set @s kbt.creator 1
scoreboard players set @s kbt.rc_use 0
scoreboard players set @s kbt.rc_carrot 0
scoreboard players set @s kbt.rc_chest 0
scoreboard players set @s kbt.rc_barrel 0
scoreboard players set @s kbt.rc_trapped 0
scoreboard players set @s kbt.rc_shulker 0
scoreboard players set @s kbt.rc_cd 0
gamemode creative @s
function kbt:arena/mark_creative_dirty
execute unless data storage kbt:routes draft run function kbt:routes/creator/new_draft
execute store result score #rc_tool kbt.settings run data get storage kbt:routes draft.tool
execute unless score #rc_tool kbt.settings matches 1..8 unless score #rc_tool kbt.settings matches 10..21 unless score #rc_tool kbt.settings matches 23 run scoreboard players set #rc_tool kbt.settings 1
execute store result storage kbt:routes draft.tool int 1 run scoreboard players get #rc_tool kbt.settings
function kbt:loadout/editor/apply
function kbt:routes/creator/give_wand
function kbt:routes/creator/visuals/rebuild
function kbt:practice/difficulty
execute unless data storage kbt:routes draft{mode:"movement"} run tellraw @s {"text":"Route Creator: use the authoring tools to add points Block tools raycast up to 6 blocks Checkpoint opens the next stage Draft changes are stored automatically","color":"aqua"}
execute if data storage kbt:routes draft{mode:"movement"} run tellraw @s {"text":"Use Get Tools to edit the trial, Save Trial to keep changes, or Play Trial to test from Start","color":"aqua"}
function kbt:routes/creator/menu
