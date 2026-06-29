# ========================================================
# TEMPORAL TOWER - SERVER INITIALIZATION
# ========================================================

# Define objectives
scoreboard objectives add temporal_tower_team_id dummy
scoreboard objectives add temporal_tower_player_count dummy
scoreboard objectives add temporal_tower_has_instance dummy

# Register the debug toggle objective
scoreboard objectives add temporal_tower_debug dummy

# Summon the global tracking entity at the hub coordinates
summon marker 100 100 100 {Tags:["temporal_tower_team_brain"]}

# Initialize the automatic team index counter to 1
scoreboard players set @e[tag=temporal_tower_team_brain,limit=1] temporal_tower_team_id 1