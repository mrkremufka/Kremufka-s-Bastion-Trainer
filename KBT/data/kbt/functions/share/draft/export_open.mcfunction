data modify storage kbt:share payload set value {v:1,kind:"draft"}
data modify storage kbt:share payload.record set from storage kbt:share draft_export
data remove storage kbt:share payload.record.id
data remove storage kbt:share payload.record.generation
data remove storage kbt:share payload.record.layout
data remove storage kbt:share payload.record.visuals
data remove storage kbt:share payload.record.share
data remove storage kbt:share payload.record.shared_import
scoreboard players set #sh_booth kbt.settings 1
function kbt:share/booth/open
