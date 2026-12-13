execute store result score #ri_page kbt.settings run data get storage kbt:route_info view.page
execute store result score #ri_pages kbt.settings run data get storage kbt:route_info view.record.info
execute if score @s kbt.rb_info matches 11 if score #ri_page kbt.settings matches 2.. run scoreboard players remove #ri_page kbt.settings 1
execute if score @s kbt.rb_info matches 12 if score #ri_page kbt.settings < #ri_pages kbt.settings run scoreboard players add #ri_page kbt.settings 1
execute store result storage kbt:route_info view.page int 1 run scoreboard players get #ri_page kbt.settings
function kbt:route_browser/catalog/info/render
