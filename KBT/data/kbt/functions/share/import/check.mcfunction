execute if data storage kbt:share payload{v:1,kind:"movement_playlist"} run function kbt:movement/playlists/import/request
execute if data storage kbt:share payload{v:1,kind:"draft"} run function kbt:share/draft/check
execute unless data storage kbt:share payload{v:1,kind:"movement_playlist"} unless data storage kbt:share payload{v:1,kind:"draft"} run function kbt:share/import/check_route
