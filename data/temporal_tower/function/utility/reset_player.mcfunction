# ============================================================
# TEMPORAL TOWER - RESET SINGLE PLAYER STATE
# Called by: operator -> /function temporal_tower:utility/reset_player
#            or internal systems on player departure
# Context  : Executed AS the target player
# ============================================================
# Resets all TT-managed state for one player:
#   • Clears tracking scores and tags
#   • Removes the player from their current TT team slot (if any)
#   • Sends a confirmation message
#
# NOTE: Pre-made (external) teams are intentionally NOT touched.
# ============================================================

# ── 1. Capture the current team slot before wiping scores ────
# We need to build the team name from the old ID, so capture it first
data remove storage temporal_tower:temp matchmaking
data modify storage temporal_tower:temp matchmaking set value {current_team:0}
execute store result storage temporal_tower:temp matchmaking.current_team int 1 run scoreboard players get @s temporal_tower_team_id

# ── 2. Leave the TT-managed slot (macro) ────────────────────
# Only fires if the player actually had a valid team ID (> 0)
execute if score @s temporal_tower_team_id matches 1.. run function temporal_tower:team/leave with storage temporal_tower:temp matchmaking

# ── 3. Wipe scores ───────────────────────────────────────────
scoreboard players set @s temporal_tower_has_instance 0
scoreboard players reset @s temporal_tower_team_id

# ── 4. Remove all TT tags ────────────────────────────────────
tag @s remove temporal_tower_has_team
tag @s remove temporal_tower_player_processing

# ── 5. Clean up temp storage for this player ────────────────
data remove storage temporal_tower:temp matchmaking

# ── 6. Confirmation ──────────────────────────────────────────
tellraw @s {"text":"[Temporal Tower] Your state has been successfully reset.","color":"green"}
