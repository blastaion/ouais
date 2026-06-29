# ============================================================
# TEMPORAL TOWER - RESET TEAM SIZE COUNTER
# Called by: team/find_team.mcfunction, team/check_custom_team.mcfunction
# Context  : Can be called from any context
# ============================================================
# Resets the shared temporary accumulator used by all size-check
# macros. Must be called before any counting loop to guarantee
# a clean slate, especially since the objective is global.
# ============================================================

scoreboard players set #current_size temporal_tower_player_count 0
