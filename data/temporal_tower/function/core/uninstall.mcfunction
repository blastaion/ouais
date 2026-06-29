# ========================================================
# TEMPORAL TOWER - UNINSTALL & RESET SCRIPT
# ========================================================

# Remove all scoreboard objectives created by the datapack
scoreboard objectives remove temporal_tower_team_id
scoreboard objectives remove temporal_tower_player_count
scoreboard objectives remove temporal_tower_has_instance

# Kill the centralized tracking marker
kill @e[tag=temporal_tower_team_brain]

# Clear data from all online players
scoreboard players reset * temporal_tower_team_id
scoreboard players reset * temporal_tower_player_count
scoreboard players reset * temporal_tower_has_instance
tag @a remove temporal_tower_has_team

# Notify operators
tellraw @a[gamemode=creative] {"text":"[Temporal Tower] Datapack scoreboards, tags, and system entities have been successfully removed.","color":"green"}