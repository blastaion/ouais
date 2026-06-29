# ========================================================
# TEMPORAL TOWER - MACRO: SOLO TEAM ASSIGNMENT
# ========================================================

# Debug print (Using $(target_id) from storage)
$execute if score #global temporal_tower_debug matches 1 run tellraw @a {"text":"[DEBUG 3] Inside macro. Target ID: $(target_id)","color":"dark_gray"}

# Count how many players currently occupy the tested queue group
$execute as @a[team=temporal_tower_team_$(target_id)] run scoreboard players add #current_size temporal_tower_player_count 1

# If the target team did not exist yet, register it dynamically within Minecraft
$execute if score #current_size temporal_tower_player_count matches 0 run team add temporal_tower_team_$(target_id)

# SUCCESS: The team has available room (0 to 3 players), assign the solo player to it
$execute if score #current_size temporal_tower_player_count matches ..3 run team join temporal_tower_team_$(target_id) @s

# FAILURE: The team is completely full (4/4 players), issue a rejection notification
$execute if score #current_size temporal_tower_player_count matches 4.. run tellraw @s '{"text":"[Temporal Tower] The team temporal_tower_team_$(target_id) is currently full (4/4). Searching for another match...","color":"orange"}'

# Run the post-matchmaking validation script
function temporal_tower:team/check_team_size_post