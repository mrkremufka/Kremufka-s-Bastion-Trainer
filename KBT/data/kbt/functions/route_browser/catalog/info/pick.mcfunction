data remove storage kbt:route_info view
execute if score @s kbt.rb_info matches 1 if data storage kbt:route_browser chat_choices[0] run data modify storage kbt:route_info view.record set from storage kbt:route_browser chat_choices[0]
execute if score @s kbt.rb_info matches 2 if data storage kbt:route_browser chat_choices[1] run data modify storage kbt:route_info view.record set from storage kbt:route_browser chat_choices[1]
execute if score @s kbt.rb_info matches 3 if data storage kbt:route_browser chat_choices[2] run data modify storage kbt:route_info view.record set from storage kbt:route_browser chat_choices[2]
execute if score @s kbt.rb_info matches 4 if data storage kbt:route_browser chat_choices[3] run data modify storage kbt:route_info view.record set from storage kbt:route_browser chat_choices[3]
execute if score @s kbt.rb_info matches 5 if data storage kbt:route_browser chat_choices[4] run data modify storage kbt:route_info view.record set from storage kbt:route_browser chat_choices[4]
execute if score @s kbt.rb_info matches 6 if data storage kbt:route_browser chat_choices[5] run data modify storage kbt:route_info view.record set from storage kbt:route_browser chat_choices[5]
execute if score @s kbt.rb_info matches 7 if data storage kbt:route_browser chat_choices[6] run data modify storage kbt:route_info view.record set from storage kbt:route_browser chat_choices[6]
execute if score @s kbt.rb_info matches 8 if data storage kbt:route_browser chat_choices[7] run data modify storage kbt:route_info view.record set from storage kbt:route_browser chat_choices[7]
execute if score @s kbt.rb_info matches 9 if data storage kbt:route_browser chat_choices[8] run data modify storage kbt:route_info view.record set from storage kbt:route_browser chat_choices[8]
execute if score @s kbt.rb_info matches 10 if data storage kbt:route_browser chat_choices[9] run data modify storage kbt:route_info view.record set from storage kbt:route_browser chat_choices[9]
execute if data storage kbt:route_info view.record.id run function kbt:route_browser/catalog/info/show
