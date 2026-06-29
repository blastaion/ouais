# ============================================================
# TEMPORAL TOWER - UTILITY: RECURSIVE TEAM REMOVAL LOOP
# Called by: utility/clear_all_teams.mcfunction (then self-recurses)
# Context  : Uses #loop_id as the current iteration counter
# ============================================================
# Iterates from #loop_id down to 1 (inclusive).
# Each iteration:
#   1. Writes current_id into temp storage
#   2. Calls macro_remove_team to delete the named team
#   3. Decrements the counter
#   4. Recurses if counter is still ≥ 1
#   5. When counter reaches 0, resets Brain to slot 1
# ============================================================

# ── Guard: stop if there is nothing to iterate ───────────────
execute if score #loop_id temporal_tower_team_id matches ..0 run return 0

# ── Debug: log the current iteration ────────────────────────
execute if score #global temporal_tower_debug matches 1 run tellraw @a ["",{"text":"[DEBUG loop_remove_teams] Removing slot #","color":"yellow"},{"score":{"name":"#loop_id","objective":"temporal_tower_team_id"},"color":"gold"}]

# ── Write the current index into temp storage for the macro ──
execute store result storage temporal_tower:temp loop.current_id int 1 run scoreboard players get #loop_id temporal_tower_team_id

# ── Call the macro to remove this specific team ──────────────
function temporal_tower:utility/macro_remove_team with storage temporal_tower:temp loop

# ── Decrement and recurse ────────────────────────────────────
scoreboard players remove #loop_id temporal_tower_team_id 1
execute if score #loop_id temporal_tower_team_id matches 1.. run function temporal_tower:utility/loop_remove_teams

# ── Final: reset Brain counter to baseline ───────────────────
execute if score #loop_id temporal_tower_team_id matches ..0 run scoreboard players set @e[tag=temporal_tower_team_brain,limit=1] temporal_tower_team_id 1
