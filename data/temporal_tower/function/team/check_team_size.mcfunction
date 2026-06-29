# ============================================================
# TEMPORAL TOWER - MACRO: SOLO TEAM SLOT CHECK & ASSIGNMENT
# Called by: team/find_team.mcfunction
# Context  : Executed AS the player, macro arg = {target_id: <int>}
# ============================================================
# Flow:
#   1. Count current members of the target queue slot
#   2. Create the team if it did not exist yet (size == 0)
#   3. If slot has room (0–3 members) -> join the team
#   4. If slot is full (4 members)    -> advance Brain and notify
#   5. Delegate post-resolution to check_team_size_post
# ============================================================

# ── 1. Debug: entering macro ─────────────────────────────────
$execute if score #global temporal_tower_debug matches 1 run tellraw @a {"text":"[DEBUG check_team_size] Checking slot $(target_id)","color":"dark_gray"}

# ── 2. Count members already in this slot ───────────────────
$execute as @a[team=temporal_tower_team_$(target_id)] run scoreboard players add #current_size temporal_tower_player_count 1

# ── 3. Create the team if it is brand new ───────────────────
$execute if score #current_size temporal_tower_player_count matches 0 run team add temporal_tower_team_$(target_id)

# ── 4a. Slot available: join the team ────────────────────────
$execute if score #current_size temporal_tower_player_count matches ..3 run team join temporal_tower_team_$(target_id) @s

# ── 4b. Slot full: notify and let post-handler advance Brain ─
#$execute if score #current_size temporal_tower_player_count matches 4.. run execute as @s run tellraw @s {"text":"[Temporal Tower] Team slot $(target_id) is full (4/4). Searching for the next available slot...","color":"orange"}
$execute if score #current_size temporal_tower_player_count matches 4.. run tellraw @s '{"text":"[Temporal Tower] Team slot $(target_id) is full (4/4). Searching for the next available slot...","color":"orange"}'

# ── 5. Debug: result of the size check ───────────────────────
$execute if score #global temporal_tower_debug matches 1 run tellraw @a ["",{"text":"[DEBUG check_team_size] Slot $(target_id) had ","color":"dark_gray"},{"score":{"name":"#current_size","objective":"temporal_tower_player_count"},"color":"aqua"},{"text":" member(s) before join.","color":"dark_gray"}]

# ── 6. Post-resolution handler ───────────────────────────────
function temporal_tower:team/check_team_size_post
