# ========================================================
# TEMPORAL TOWER - UTILITY: TOGGLE DEBUG LOGS
# ========================================================

# If the score doesn't exist yet, initialize it to 0 (Disabled)
execute unless score #global temporal_tower_debug = #global temporal_tower_debug run scoreboard players set #global temporal_tower_debug 0

# If it's 0, make it 1. If it's 1, make it 0.
# Trick: Add 1, then if it reaches 2, reset to 0.
scoreboard players add #global temporal_tower_debug 1
execute if score #global temporal_tower_debug matches 2 run scoreboard players set #global temporal_tower_debug 0

# Feedback messages
execute if score #global temporal_tower_debug matches 1 run tellraw @a {"text":"[Temporal Tower] Debug Mode ENABLED","color":"green"}
execute if score #global temporal_tower_debug matches 0 run tellraw @a {"text":"[Temporal Tower] Debug Mode DISABLED","color":"red"}