scoreboard players set #rc_tool kbt.settings 5
execute if data storage kbt:routes draft{checkpoint_regenerate:1b} run scoreboard players set #rc_tool kbt.settings 14
execute store result storage kbt:routes draft.tool int 1 run scoreboard players get #rc_tool kbt.settings
function kbt:routes/creator/tool_label
function kbt:routes/creator/points/add
