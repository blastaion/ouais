# ========================================================
# TEMPORAL TOWER - POST SOLO MATCHMAKING RESOLUTION
# ========================================================

# If the player successfully found a spot, grant them the validation tag
execute if score #current_size temporal_tower_player_count matches ..3 run tag @s add temporal_tower_has_team

# If the target team was full, advance the global brain to the next index for the next tick
execute if score #current_size temporal_tower_player_count matches 4.. run scoreboard players add @e[tag=temporal_tower_team_brain,limit=1] temporal_tower_team_id 1

# We can now release the Player processing
tag @s remove temporal_tower_player_processing