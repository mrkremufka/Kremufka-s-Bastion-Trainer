data remove storage kbt:route_inv key
execute if data storage kbt:route_inv target.import_key run data modify storage kbt:route_inv key set from storage kbt:route_inv target.import_key
execute unless data storage kbt:route_inv key if data storage kbt:route_inv target.share run data modify storage kbt:route_inv key set from storage kbt:route_inv target.share
execute unless data storage kbt:route_inv key if data storage kbt:route_inv target.id run data modify storage kbt:route_inv key set from storage kbt:route_inv target.id
