# ========================================================
# TEMPORAL TOWER - UTILITY: DYNAMIC LEAVE MACRO
# ========================================================

# Debug print
$execute if score #global temporal_tower_debug matches 1 run tellraw @a {"text":"[DEBUG RESET] Leave de l'équipe : $(current_team)","color":"gray"}

# Leave only temporal_tower team
$team leave @s[team=temporal_tower_team_$(current_team)]