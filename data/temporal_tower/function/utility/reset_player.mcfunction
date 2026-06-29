# ========================================================
# TEMPORAL TOWER - UTILITY: RESET SINGLE PLAYER STATE
# ========================================================

# Reset standard scoreboard tracking for the player
scoreboard players set @s temporal_tower_has_instance 0
scoreboard players reset @s temporal_tower_team_id

# Remove tracking tags
tag @s remove temporal_tower_has_team
tag @s remove temporal_tower_player_processing


data remove storage temporal_tower:temp matchmaking
data modify storage temporal_tower:temp matchmaking set value {current_team:0}
execute store result storage temporal_tower:temp matchmaking.current_team int 1 run scoreboard players get @s temporal_tower_team_id

function temporal_tower:team/leave with storage temporal_tower:temp matchmaking

scoreboard players reset @s temporal_tower_team_id

# Feedback to the player
tellraw @s {"text":"[Temporal Tower] Your player state has been dynamically reset.","color":"green"}