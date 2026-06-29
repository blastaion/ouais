# ========================================================
# TEMPORAL TOWER - PREMADE GROUP PROCESSING ROUTINE
# ========================================================

# Extract the player's existing team identifier string and save it to temporary storage
data modify storage temporal_tower:temp team set from entity @s Team

# Reset sizing calculation
function temporal_tower:team/reset_count

# Trigger the macro using the stored team name data
function temporal_tower:team/validate_custom_team_size with storage temporal_tower:temp