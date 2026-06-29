# ============================================================
# TEMPORAL TOWER - UTILITY: TOGGLE DEBUG MODE
# Called by: operator -> /function temporal_tower:utility/debug
# Context  : Should be run by operators only (no permission guard
#            at this level — rely on vanilla operator-only function
#            tags if needed)
# ============================================================
# Toggles the global debug flag between 0 (off) and 1 (on).
# When enabled, all internal functions emit verbose tellraw logs.
# ============================================================

# ── Ensure the score exists before arithmetic ────────────────
execute unless score #global temporal_tower_debug = #global temporal_tower_debug run scoreboard players set #global temporal_tower_debug 0

# ── Toggle: add 1, wrap back to 0 if it reaches 2 ───────────
scoreboard players add #global temporal_tower_debug 1
execute if score #global temporal_tower_debug matches 2.. run scoreboard players set #global temporal_tower_debug 0

# ── Feedback ─────────────────────────────────────────────────
execute if score #global temporal_tower_debug matches 1 run tellraw @a {"text":"[Temporal Tower] Debug mode ENABLED — verbose logs are now active.","color":"green","bold":true}

execute if score #global temporal_tower_debug matches 0 run tellraw @a {"text":"[Temporal Tower] Debug mode DISABLED.","color":"red"}
