execute unless data storage kbt:share payload{v:1,kind:"draft"} run function kbt:share/import/commit_standard
execute if data storage kbt:share payload{v:1,kind:"draft"} run function kbt:share/draft/commit
