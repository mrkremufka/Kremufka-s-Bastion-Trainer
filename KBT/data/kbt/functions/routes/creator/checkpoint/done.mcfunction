data remove storage kbt:routes draft.checkpoint_chain
data remove storage kbt:routes draft.checkpoint_regenerate
function kbt:routes/creator/visuals/rebuild
tellraw @s {"text":"Checkpoint saved to the draft You can continue adding route tasks","color":"green"}
