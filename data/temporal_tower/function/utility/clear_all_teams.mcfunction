# ========================================================
# TEMPORAL TOWER - UTILITY: RESET ALL TEAMS
# ========================================================

tellraw @a {"text":"[DEBUG CLEAN 1] Initialisation du nettoyage global...","color":"light_purple"}

scoreboard players operation #loop_id temporal_tower_team_id = @e[tag=temporal_tower_team_brain,limit=1] temporal_tower_team_id

tellraw @a ["",{"text":"[DEBUG CLEAN 1.5] Nombre max de teams détectées dans le Brain : ","color":"light_purple"},{"score":{"name":"#loop_id","objective":"temporal_tower_team_id"},"color":"aqua","bold":true}]

data remove storage temporal_tower:temp loop
data modify storage temporal_tower:temp loop set value {current_id:0}

function temporal_tower:utility/loop_remove_teams