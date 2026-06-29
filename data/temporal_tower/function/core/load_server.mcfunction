# ============================================================
# TEMPORAL TOWER - SERVER INITIALIZATION
# Called by: data/temporal_tower/tags/functions/load.json
# Trigger  : #minecraft:load (once on datapack load / reload)
# ============================================================

# ── Scoreboards ─────────────────────────────────────────────
# Silently skip creation if the objective already exists
# (prevents "already an objective" errors on /reload)
scoreboard objectives add temporal_tower_team_id dummy "[TT] Team ID"
scoreboard objectives add temporal_tower_player_count dummy "[TT] Player Count"
scoreboard objectives add temporal_tower_has_instance dummy "[TT] Has Instance"
scoreboard objectives add temporal_tower_debug dummy "[TT] Debug Mode"
scoreboard objectives add temporal_tower_brain_missing dummy "[TT] Brain Missing"
scoreboard objectives add temporal_tower_slot_offset dummy "[TT] Slot Z Offset"
data modify storage temporal_tower:slots free set value [0, 300, 600, 900, 1200]

# ── Debug flag default ───────────────────────────────────────
# Only set to 0 if it has never been assigned
# (preserves operator's setting across reloads)
execute unless score #global temporal_tower_debug = #global temporal_tower_debug run scoreboard players set #global temporal_tower_debug 0

# ── Brain entity ─────────────────────────────────────────────
# Kill any stale brain that may have survived a /reload
# then summon a fresh one at the designated hub origin
kill @e[tag=temporal_tower_team_brain,limit=1]
summon marker 100 100 100 {Tags:["temporal_tower_team_brain"],CustomName:'"[TT] Brain"',CustomNameVisible:0b}

# ── Brain state bootstrap ────────────────────────────────────
# Next available queue slot starts at index 1
scoreboard players set @e[tag=temporal_tower_team_brain,limit=1] temporal_tower_team_id 1

# ── Confirmation ─────────────────────────────────────────────
tellraw @a[gamemode=creative] {"text":"[Temporal Tower] Datapack loaded and initialized successfully.","color":"green"}
