# ============================================================
# TEMPORAL TOWER - FULL UNINSTALL
# Called by: operator manually -> /function temporal_tower:core/uninstall
# WARNING  : This is irreversible. All TT data will be erased.
# ============================================================

# ── Teams ────────────────────────────────────────────────────
function temporal_tower:utility/clear_all_teams

# ── System entities ──────────────────────────────────────────
kill @e[tag=temporal_tower_team_brain]
tellraw @a[gamemode=creative] {"text":"[Temporal Tower] CRITICAL: Brain entity missing. Run the load function to restore it.","color":"red"}

# ── Player state cleanup ─────────────────────────────────────
tag @a remove temporal_tower_has_team
tag @a remove temporal_tower_player_processing

scoreboard players reset @a temporal_tower_team_id
scoreboard players reset @a temporal_tower_player_count
scoreboard players reset @a temporal_tower_has_instance
#scoreboard players reset @a temporal_tower_debug

# ── Fake Player ───────────────────────────
#scoreboard players reset #global temporal_tower_debug
scoreboard players reset #global temporal_tower_brain_missing
scoreboard players reset #current_size temporal_tower_player_count
scoreboard players reset #loop_id temporal_tower_team_id
scoreboard players reset #tp_z temporal_tower_slot_offset

# ── Scoreboard objectives ────────────────────────────────────
scoreboard objectives remove temporal_tower_team_id
scoreboard objectives remove temporal_tower_player_count
scoreboard objectives remove temporal_tower_has_instance
#scoreboard objectives remove temporal_tower_debug
scoreboard objectives remove temporal_tower_brain_missing
scoreboard objectives remove temporal_tower_slot_offset

# ── Temp storage ─────────────────────────────────────────────
data remove storage temporal_tower:temp matchmaking
data remove storage temporal_tower:temp loop
data remove storage temporal_tower:temp team
data remove storage temporal_tower:temp instance
data remove storage temporal_tower:temp tp
data remove storage temporal_tower:temp release
data remove storage temporal_tower:slots free


# ── Confirmation ─────────────────────────────────────────────
tellraw @a[gamemode=creative] {"text":"[Temporal Tower] Uninstall complete. All scoreboards, tags, entities and storage have been removed.","color":"green"}