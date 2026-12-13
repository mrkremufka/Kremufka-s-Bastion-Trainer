scoreboard players set #rc_text_restore kbt.settings 0
execute unless data storage kbt:route_text pending.element.text.value if data storage kbt:route_text pending.element.text.json run scoreboard players set #rc_text_restore kbt.settings 1
execute if data storage kbt:route_text pending.element.text{value:""} if data storage kbt:route_text pending.element.text.json run scoreboard players set #rc_text_restore kbt.settings 1
execute if score #rc_text_restore kbt.settings matches 1 run data modify storage kbt:route_text pending.element.text.value set from storage kbt:route_text pending.element.text.json
execute if score #rc_text_restore kbt.settings matches 1 run data modify storage kbt:route_text pending.element.text.advanced set value 1
execute unless data storage kbt:route_text pending.element.text.advanced run data modify storage kbt:route_text pending.element.text.advanced set value 0
