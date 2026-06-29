# ============================================================
# TEMPORAL TOWER - MACRO: REMOVE A SINGLE TEAM BY INDEX
# Called by: utility/loop_remove_teams.mcfunction
# Context  : Pure macro, arg = {current_id: <int>}
# ============================================================
# Removes the Minecraft team named temporal_tower_team_<N>.
# If the team does not exist (e.g. was never created because
# that slot was skipped), the command silently fails — which
# is the expected and safe behavior.
# ============================================================

# ── Remove the team ──────────────────────────────────────────
$team remove temporal_tower_team_$(current_id)

# ── Debug: log the deletion ──────────────────────────────────
$execute if score #global temporal_tower_debug matches 1 run tellraw @a {"text":"[DEBUG macro_remove_team] Removed temporal_tower_team_$(current_id)","color":"red"}
