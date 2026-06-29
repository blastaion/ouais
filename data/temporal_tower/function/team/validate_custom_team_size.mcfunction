# ============================================================
# TEMPORAL TOWER - MACRO: PRE-MADE GROUP VALIDATION & ROUTING
# Called by: team/check_custom_team.mcfunction
# Context  : Executed AS the player, macro arg = {team: "<string>"}
# ============================================================
# Flow:
#   1. Count all members of the pre-made team
#   2. Reject if the group is too large (> 4 players)
#   3. If valid, check whether an instance already exists
#      CASE A -> First arrival: create the instance, teleport all members
#      CASE B -> Late arrival:  teleport directly to the existing instance
#   4. Lock the player's instance state, release processing tag
# ============================================================

# ── 1. Count all members of this custom team ─────────────────
$execute as @a[team=$(team)] run scoreboard players add #current_size temporal_tower_player_count 1

# ── 2. Reject oversized groups (> 4 players) ─────────────────
$execute if score #current_size temporal_tower_player_count matches 5.. run return run tellraw @s {"text":"[Temporal Tower] Your team ($(team)) exceeds the 4-player limit. Operation cancelled.","color":"red"}

# ── 3. Sync this player's instance state from the global record ─
$scoreboard players operation @s temporal_tower_has_instance = #$(team) temporal_tower_has_instance

# ── CASE A: No instance exists yet -> create and route ────────
$execute if score @s temporal_tower_has_instance matches 0 run wm create instance_$(team) temporal_tower_template.zip

$execute if score @s temporal_tower_has_instance matches 0 run scoreboard players set #$(team) temporal_tower_has_instance 1

$execute if score @s temporal_tower_has_instance matches 0 run execute in temporal_tower:instance_$(team) run tp @s 0 0 0

# ── CASE B: Instance already exists -> route directly ─────────
$execute if score @s temporal_tower_has_instance matches 1 run execute in temporal_tower:instance_$(team) run tp @s 0 0 0

# ── 4. Finalize: lock state, release lock ────────────────────
scoreboard players set @s temporal_tower_has_instance 1
tag @s remove temporal_tower_player_processing
tag @s add temporal_tower_has_team

# ── Debug ────────────────────────────────────────────────────
$execute if score #global temporal_tower_debug matches 1 run tellraw @a {"text":"[DEBUG validate_custom_team_size] Routing complete for team $(team)","color":"dark_gray"}
