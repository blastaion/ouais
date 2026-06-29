# ============================================================
# TEMPORAL TOWER - POST SOLO MATCHMAKING RESOLUTION
# Called by: team/check_team_size.mcfunction
# Context  : Executed AS the player after a slot check
# ============================================================
# Flow:
#   • Success (slot had 0–3 members) -> tag the player as matched
#     and trigger setup_solo_group (creates instance if 1st player,
#     or teleports directly if instance already exists)
#   • Failure (slot was full at 4)   -> advance Brain to next slot
#   • Always: release the processing lock
# ============================================================

# ── SUCCESS path: slot was available ─────────────────────────
# Grant the "has team" confirmation tag
execute if score #current_size temporal_tower_player_count matches ..3 run tag @s add temporal_tower_has_team
execute if score #current_size temporal_tower_player_count matches ..3 run function temporal_tower:instance/setup_solo_group

# ── FAILURE path: slot was already full ─────────────────────
# Advance the Brain's pointer to the next slot so the next tick
# will try a fresh queue entry
execute if score #current_size temporal_tower_player_count matches 4.. run scoreboard players add @e[tag=temporal_tower_team_brain,limit=1] temporal_tower_team_id 1

# ── Debug ────────────────────────────────────────────────────
execute if score #global temporal_tower_debug matches 1 run tellraw @a ["",{"text":"[DEBUG check_team_size_post] resolved with size ","color":"dark_gray"},{"score":{"name":"#current_size","objective":"temporal_tower_player_count"},"color":"aqua"},{"text":" -> has_team=","color":"dark_gray"},{"nbt":"Tags","entity":"@s","color":"yellow"}]

# ── Always: release the processing lock ─────────────────────
tag @s remove temporal_tower_player_processing
