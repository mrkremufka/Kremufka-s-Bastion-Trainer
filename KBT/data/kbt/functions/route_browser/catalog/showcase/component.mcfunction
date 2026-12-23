data modify storage kbt:route_showcase row set value '{"text":" [Showcase]","color":"dark_gray"}'
function kbt:route_browser/catalog/showcase/legacy
execute if data storage kbt:route_showcase input.showcase_json run data modify storage kbt:route_showcase row set from storage kbt:route_showcase input.showcase_json
