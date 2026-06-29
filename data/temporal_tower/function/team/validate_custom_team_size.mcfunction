# ========================================================
# TEMPORAL TOWER - MACRO: PREMADE GROUP VALIDATION & WORLD GEN
# ========================================================

# Count total active members belonging to this custom premade squad
$execute as @a[team=$(team)] run scoreboard players add #current_size temporal_tower_player_count 1

# CRITICAL ERROR: Group size violates restriction (5 or more players), abort transaction
$execute if score #current_size temporal_tower_player_count matches 5.. run tellraw @s {"text":"[Temporal Tower] Your custom team ($(team)) exceeds the maximum capacity allowed (4 players max). Operation cancelled.","color":"red"}

# VALID STATUS: Group size complies with restriction (1 to 4 players)
# Fetch the generation status of this squad's dimension from global storage records
$scoreboard players operation @s temporal_tower_has_instance = #$(team) temporal_tower_has_instance

# CASE A: First instance arrival (Dimension does not exist yet) -> Trigger generation via World Manager
$execute if score @s temporal_tower_has_instance matches 0 run wm create instance_$(team) temporal_tower_template.zip
$execute if score @s temporal_tower_has_instance matches 0 run scoreboard players set #$(team) temporal_tower_has_instance 1
$execute if score @s temporal_tower_has_instance matches 0 run execute in temporal_tower:instance_$(team) run tp @s 0 64 0

# CASE B: Late group arrival (Dimension is already online) -> Perform direct routing to the shared world
$execute if score @s temporal_tower_has_instance matches 1 run execute in temporal_tower:instance_$(team) run tp @s 0 64 0

# TRANSACTION FINALIZATION: Lock score state to disable further processing loops on this entity at the hub
scoreboard players set @s temporal_tower_has_instance 1