# ========================================================
# TEMPORAL TOWER - MACRO: REMOVE TEAM
# ========================================================

$team remove temporal_tower_team_$(current_id)

$execute if score #global temporal_tower_debug matches 1 run tellraw @a {"text":"[DEBUG] Suppression de la team : temporal_tower_team_$(current_id)","color":"red"}