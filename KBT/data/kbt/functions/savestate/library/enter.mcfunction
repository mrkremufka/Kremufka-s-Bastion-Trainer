function kbt:movement/playlist/cancel
function kbt:routes/practice/stop
function kbt:practice/clear_drops
function kbt:savestate/reset_drops
function kbt:settings/clear_tokens
data modify storage kbt:savestate current set from storage kbt:savestate_library pending
function kbt:savestate/library/reset_timer
execute if data storage kbt:savestate current{mode:0} run tag @s remove kbt.rp_context
execute if data storage kbt:savestate current{mode:1} run tag @s add kbt.rp_context
tag @s remove kbt.mv_context
execute if data storage kbt:savestate current{mode:0} run data modify storage kbt:general_practice scenario set from storage kbt:savestate current.context
execute if data storage kbt:savestate current{mode:1} run data modify storage kbt:route_practice last_id set from storage kbt:savestate current.route.route.id
execute if data storage kbt:savestate current{difficulty:0} run difficulty peaceful
execute if data storage kbt:savestate current{difficulty:1} run difficulty easy
execute if data storage kbt:savestate current{difficulty:2} run difficulty normal
execute if data storage kbt:savestate current{difficulty:3} run difficulty hard
function kbt:savestate/restore
