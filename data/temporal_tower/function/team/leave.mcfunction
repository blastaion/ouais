# ============================================================
# TEMPORAL TOWER - MACRO: DYNAMIC TEAM LEAVE
# Called by: utility/reset_player.mcfunction
# Context  : Executed AS the player, macro arg = {current_team: <int>}
# ============================================================
# Uses a macro to build the team name dynamically so that only
# the matching temporal_tower team is targeted, leaving any
# external/pre-made teams untouched.
# ============================================================

# ── Debug: log which slot we are leaving ────────────────────
$execute if score #global temporal_tower_debug matches 1 run tellraw @a {"text":"[DEBUG leave] Leaving temporal_tower_team_$(current_team)","color":"gray"}

# ── Leave only the temporal_tower-managed slot ───────────────
# The extra team= filter is a safety net: if the player was already
# moved out of this team, the command becomes a no-op instead of erroring.
$team leave @s[team=temporal_tower_team_$(current_team)]
