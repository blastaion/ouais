# ============================================================
# TEMPORAL TOWER - SOLO MATCHMAKING ENTRY POINT
# Called by: core/main_loop.mcfunction (CASE 1)
# Context  : Executed AS the player seeking a team, AT the player
# ============================================================
# Flow:
#   1. Guard: prevent double-processing
#   2. Mark the player as being processed
#   3. Read the Brain's current target queue index
#   4. Reset the size counter, prepare the NBT payload
#   5. Delegate to the macro check_team_size
# ============================================================

# ── 1. Guard: skip if already processing ────────────────────
# (belt-and-suspenders on top of main_loop's tag filter)
execute if entity @s[tag=temporal_tower_player_processing] run return 0

# ── 2. Lock the player against re-entry ─────────────────────
tag @s add temporal_tower_player_processing

# ── 3. Brain guard ──────────────────────────────────────────
execute unless entity @e[tag=temporal_tower_team_brain,limit=1] run return run tellraw @s {"text":"[Temporal Tower] Matchmaking failed: system brain is offline. Please notify an operator.","color":"red"}

# ── 4. Copy the current target queue index from the Brain ───
# Ensures the player's local score mirrors the Brain's active slot
scoreboard players operation @s temporal_tower_team_id = @e[tag=temporal_tower_team_brain,limit=1] temporal_tower_team_id

# ── 5. Reset the temporary size counter ─────────────────────
function temporal_tower:team/reset_count

# ── 6. Build the NBT payload for the macro ──────────────────
data remove storage temporal_tower:temp matchmaking
data modify storage temporal_tower:temp matchmaking set value {target_id:0}
execute store result storage temporal_tower:temp matchmaking.target_id int 1 run scoreboard players get @s temporal_tower_team_id

# ── 7. Debug: log the payload before the macro call ─────────
execute if score #global temporal_tower_debug matches 1 run tellraw @a ["",{"text":"[DEBUG find_team] target_id payload: ","color":"gray"},{"nbt":"matchmaking.target_id","storage":"temporal_tower:temp","color":"aqua"}]

# ── 8. Delegate to the macro ─────────────────────────────────
function temporal_tower:team/check_team_size with storage temporal_tower:temp matchmaking
