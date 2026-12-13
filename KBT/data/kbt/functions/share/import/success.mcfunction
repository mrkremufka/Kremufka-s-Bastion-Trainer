execute unless data storage kbt:share payload{v:1,kind:"draft"} run function kbt:share/import/success_standard
execute if data storage kbt:share payload{v:1,kind:"draft"} run function kbt:share/draft/success
