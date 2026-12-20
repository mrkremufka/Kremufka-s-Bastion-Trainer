execute in minecraft:the_nether run forceload add -998 -998
# Give forced chunks time to load their saved entities before replacing the UI.
schedule function kbt:misc/selector/create_at 20t replace
