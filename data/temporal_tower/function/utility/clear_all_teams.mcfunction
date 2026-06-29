# ============================================================
# TEMPORAL TOWER - UTILITY: CLEAR ALL MANAGED TEAMS
# Called by: operator -> /function temporal_tower:utility/clear_all_teams
# Context  : Can be run by any operator (gamemode creative or @a)
# ============================================================
# Iterates from the Brain's current highest slot index down to 1
# and removes every temporal_tower_team_<N> that was created.
# Resets the Brain's counter back to 1 afterward.
#
# WARNING: This will kick all players out of their matched teams.
#          Instance dimensions are NOT destroyed by this function.
# ============================================================

# ── Guard: brain must be online ──────────────────────────────
execute unless entity @e[tag=temporal_tower_team_brain,limit=1] run return run tellraw @s {"text":"[Temporal Tower] ERROR: Brain entity not found. Cannot clear teams.","color":"red"}

# ── Bootstrap the loop counter from the Brain's current index ─
scoreboard players operation #loop_id temporal_tower_team_id = @e[tag=temporal_tower_team_brain,limit=1] temporal_tower_team_id

# ── Debug: log how many slots will be processed ─────────────
execute if score #global temporal_tower_debug matches 1 run tellraw @a ["",{"text":"[DEBUG clear_all_teams] Clearing up to slot #","color":"light_purple"},{"score":{"name":"#loop_id","objective":"temporal_tower_team_id"},"color":"aqua","bold":true}]

# ── Prepare the recursive loop storage ───────────────────────
data remove storage temporal_tower:temp loop
data modify storage temporal_tower:temp loop set value {current_id:0}

# ── Launch the removal loop ───────────────────────────────────
function temporal_tower:utility/loop_remove_teams

# ── Confirmation ─────────────────────────────────────────────
tellraw @s {"text":"[Temporal Tower] All managed team slots have been cleared.","color":"green"}
