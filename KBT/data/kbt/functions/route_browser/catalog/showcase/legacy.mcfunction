# Canonical JSON for legacy plain-URL metadata. New links use showcase_json.
execute if data storage kbt:route_showcase input{showcase:"https://www.youtube.com/watch?v=v0FBtMrkcjo"} run data modify storage kbt:route_showcase row set value "{\"text\":\" [Showcase]\",\"color\":\"aqua\",\"clickEvent\":{\"action\":\"open_url\",\"value\":\"https://www.youtube.com/watch?v=v0FBtMrkcjo\"}}"
