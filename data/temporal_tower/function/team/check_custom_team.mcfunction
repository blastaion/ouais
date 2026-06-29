# ============================================================
# TEMPORAL TOWER - PRE-MADE GROUP ROUTING
# Called by: core/main_loop.mcfunction (CASE 2)
# Context  : Executed AS a player who already has a team, AT the player
# ============================================================
# Flow:
#   1. Lock to avoid re-entry
#   2. Read the player's current Minecraft team name into temp storage
#   3. Reset the size counter
#   4. Delegate to the macro validate_custom_team_size
# ============================================================

# ── 1. Guard: prevent double-processing ─────────────────────
execute if entity @s[tag=temporal_tower_player_processing] run return 0

# ── 2. Lock the player ───────────────────────────────────────
tag @s add temporal_tower_player_processing

# ── 3. Capture the player's current Minecraft team name ─────
# data modify stores the team string exactly as Minecraft reports it
data modify storage temporal_tower:temp team set from entity @s Team

# ── 4. Reset the size counter ────────────────────────────────
function temporal_tower:team/reset_count

# ── 5. Debug: log the captured team name ────────────────────
execute if score #global temporal_tower_debug matches 1 run tellraw @a ["",{"text":"[DEBUG check_custom_team] Player team captured: ","color":"gray"},{"nbt":"team","storage":"temporal_tower:temp","color":"aqua"}]

# ── 6. Delegate to the validation macro ─────────────────────
function temporal_tower:team/validate_custom_team_size with storage temporal_tower:temp
