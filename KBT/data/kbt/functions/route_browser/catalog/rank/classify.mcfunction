scoreboard players set #rank_max_limit kbt.settings 8640000
execute if data storage kbt:route_rank view{playlist:1b} run scoreboard players set #rank_max_limit kbt.settings 2147483647
scoreboard players set #rank_tier kbt.settings 0
execute if data storage kbt:route_rank thresholds{enabled:1b} if score #rank_count kbt.settings matches 1..10 run scoreboard players set #rank_tier kbt.settings 1
scoreboard players operation #rank_compare_cs kbt.settings = #rank_average_cs kbt.settings
scoreboard players operation #rank_remainder kbt.settings = #rank_sum kbt.settings
execute if score #rank_count kbt.settings matches 1..10 run scoreboard players operation #rank_remainder kbt.settings %= #rank_count kbt.settings
scoreboard players operation #rank_remainder kbt.settings *= #rank_5 kbt.settings
execute if score #rank_count kbt.settings matches 1..10 run scoreboard players operation #rank_remainder kbt.settings %= #rank_count kbt.settings
execute if score #rank_remainder kbt.settings matches 1.. run scoreboard players add #rank_compare_cs kbt.settings 1
scoreboard players set #rank_limit kbt.settings 0
execute store result score #rank_limit kbt.settings run data get storage kbt:route_rank thresholds.iron
execute if score #rank_tier kbt.settings matches 1.. if score #rank_limit kbt.settings matches 1.. if score #rank_limit kbt.settings <= #rank_max_limit kbt.settings if score #rank_compare_cs kbt.settings <= #rank_limit kbt.settings run scoreboard players set #rank_tier kbt.settings 2
scoreboard players set #rank_limit kbt.settings 0
execute store result score #rank_limit kbt.settings run data get storage kbt:route_rank thresholds.gold
execute if score #rank_tier kbt.settings matches 1.. if score #rank_limit kbt.settings matches 1.. if score #rank_limit kbt.settings <= #rank_max_limit kbt.settings if score #rank_compare_cs kbt.settings <= #rank_limit kbt.settings run scoreboard players set #rank_tier kbt.settings 3
scoreboard players set #rank_limit kbt.settings 0
execute store result score #rank_limit kbt.settings run data get storage kbt:route_rank thresholds.emerald
execute if score #rank_tier kbt.settings matches 1.. if score #rank_limit kbt.settings matches 1.. if score #rank_limit kbt.settings <= #rank_max_limit kbt.settings if score #rank_compare_cs kbt.settings <= #rank_limit kbt.settings run scoreboard players set #rank_tier kbt.settings 4
scoreboard players set #rank_limit kbt.settings 0
execute store result score #rank_limit kbt.settings run data get storage kbt:route_rank thresholds.diamond
execute if score #rank_tier kbt.settings matches 1.. if score #rank_limit kbt.settings matches 1.. if score #rank_limit kbt.settings <= #rank_max_limit kbt.settings if score #rank_compare_cs kbt.settings <= #rank_limit kbt.settings run scoreboard players set #rank_tier kbt.settings 5
scoreboard players set #rank_limit kbt.settings 0
execute store result score #rank_limit kbt.settings run data get storage kbt:route_rank thresholds.netherite
execute if score #rank_tier kbt.settings matches 1.. if score #rank_limit kbt.settings matches 1.. if score #rank_limit kbt.settings <= #rank_max_limit kbt.settings if score #rank_compare_cs kbt.settings <= #rank_limit kbt.settings run scoreboard players set #rank_tier kbt.settings 6
scoreboard players set #rank_limit kbt.settings 0
execute store result score #rank_limit kbt.settings run data get storage kbt:route_rank thresholds.tas
execute if score #rank_tier kbt.settings matches 1.. if score #rank_limit kbt.settings matches 1.. if score #rank_limit kbt.settings <= #rank_max_limit kbt.settings if score #rank_compare_cs kbt.settings <= #rank_limit kbt.settings run scoreboard players set #rank_tier kbt.settings 7
execute if score #rank_tier kbt.settings matches 0 run data modify storage kbt:route_rank view.rank set value "UNRANKED"
execute if score #rank_tier kbt.settings matches 0 run data modify storage kbt:route_rank view.label set value '{"text":"","bold":true,"extra":[{"text":"U","color":"#A60024"},{"text":"N","color":"#B3072A"},{"text":"R","color":"#BF0E30"},{"text":"A","color":"#CC1636"},{"text":"N","color":"#D91D3B"},{"text":"K","color":"#E62541"},{"text":"E","color":"#F22C47"},{"text":"D","color":"#FF334D"}]}'
execute if score #rank_tier kbt.settings matches 1 run data modify storage kbt:route_rank view.rank set value "Coal"
execute if score #rank_tier kbt.settings matches 1 run data modify storage kbt:route_rank view.label set value '{"bold":true,"extra":[{"text":"C","color":"#181C26"},{"text":"o","color":"#3C4250"},{"text":"a","color":"#616979"},{"text":"l","color":"#858FA3"}],"text":""}'
execute if score #rank_tier kbt.settings matches 2 run data modify storage kbt:route_rank view.rank set value "Iron"
execute if score #rank_tier kbt.settings matches 2 run data modify storage kbt:route_rank view.label set value '{"text":"","bold":true,"extra":[{"text":"I","color":"#687B91"},{"text":"r","color":"#97A6B6"},{"text":"o","color":"#C3CFDA"},{"text":"n","color":"#F2FAFF"}]}'
execute if score #rank_tier kbt.settings matches 3 run data modify storage kbt:route_rank view.rank set value "Gold"
execute if score #rank_tier kbt.settings matches 3 run data modify storage kbt:route_rank view.label set value '{"text":"","bold":true,"extra":[{"text":"G","color":"#C84A00"},{"text":"o","color":"#DB7900"},{"text":"l","color":"#ECA600"},{"text":"d","color":"#FFD500"}]}'
execute if score #rank_tier kbt.settings matches 4 run data modify storage kbt:route_rank view.rank set value "Emerald"
execute if score #rank_tier kbt.settings matches 4 run data modify storage kbt:route_rank view.label set value '{"text":"","bold":true,"extra":[{"text":"E","color":"#007A2F"},{"text":"m","color":"#0D9027"},{"text":"e","color":"#1AA71F"},{"text":"r","color":"#26BC18"},{"text":"a","color":"#33D210"},{"text":"l","color":"#40E908"},{"text":"d","color":"#4DFF00"}]}'
execute if score #rank_tier kbt.settings matches 5 run data modify storage kbt:route_rank view.rank set value "Diamond"
execute if score #rank_tier kbt.settings matches 5 run data modify storage kbt:route_rank view.label set value '{"text":"","bold":true,"extra":[{"text":"D","color":"#005BCE"},{"text":"i","color":"#0075D6"},{"text":"a","color":"#008EDE"},{"text":"m","color":"#00A8E6"},{"text":"o","color":"#00C2EF"},{"text":"n","color":"#00DBF7"},{"text":"d","color":"#00F5FF"}]}'
execute if score #rank_tier kbt.settings matches 6 run data modify storage kbt:route_rank view.rank set value "Netherite"
execute if score #rank_tier kbt.settings matches 6 run data modify storage kbt:route_rank view.label set value '{"bold":true,"extra":[{"text":"N","color":"#200033"},{"text":"e","color":"#31004D"},{"text":"t","color":"#430066"},{"text":"h","color":"#540080"},{"text":"e","color":"#650099"},{"text":"r","color":"#7600B3"},{"text":"i","color":"#8800CC"},{"text":"t","color":"#9900E6"},{"text":"e","color":"#AA00FF"}],"text":""}'
execute if score #rank_tier kbt.settings matches 7 run data modify storage kbt:route_rank view.rank set value "TAS"
execute if score #rank_tier kbt.settings matches 7 run data modify storage kbt:route_rank view.label set value '{"bold":true,"extra":[{"text":"T","color":"#7900C9"},{"text":"A","color":"#BC19DE"},{"text":"S","color":"#FF32F2"}],"text":""}'
