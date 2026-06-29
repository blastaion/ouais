# ============================================================
# TEMPORAL TOWER - SOLO: INSTANCE SETUP OR JOIN
# Called by: team/check_team_size_post.mcfunction
# Context  : Executed AS the player
# ============================================================

# ── Debug: SOLO INSTANCE SETUP ENTRY POINT ──────────────────────
execute if score #global temporal_tower_debug matches 1 run tellraw @a ["",{"text":"[DEBUG setup_solo_group] Entering. @s team_id = ","color":"dark_gray"},{"score":{"name":"@s","objective":"temporal_tower_team_id"},"color":"aqua"}]

data remove storage temporal_tower:temp instance
data modify storage temporal_tower:temp instance set value {slot_id:0}
execute store result storage temporal_tower:temp instance.slot_id int 1 run scoreboard players get @s temporal_tower_team_id

# ── Debug: Storage ───────────────────────
execute if score #global temporal_tower_debug matches 1 run tellraw @a ["",{"text":"[DEBUG setup_solo_group] Storage instance.slot_id = ","color":"dark_gray"},{"nbt":"instance.slot_id","storage":"temporal_tower:temp","color":"aqua"}]

function temporal_tower:instance/setup_solo_group_macro with storage temporal_tower:temp instance