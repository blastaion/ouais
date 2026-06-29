# ========================================================
# TEMPORAL TOWER - UTILITY: LOOP REMOVE TEAMS
# ========================================================

tellraw @a ["",{"text":"[DEBUG LOOP] Itération en cours. Compteur actuel (#loop_id) = ","color":"yellow"},{"score":{"name":"#loop_id","objective":"temporal_tower_team_id"},"color":"gold"}]

execute store result storage temporal_tower:temp loop.current_id int 1 run scoreboard players get #loop_id temporal_tower_team_id

tellraw @a ["",{"text":"[DEBUG LOOP] NBT envoyé à la macro : ","color":"gray"},{"nbt":"loop","storage":"temporal_tower:temp"}]

function temporal_tower:team/remove with storage temporal_tower:temp loop

scoreboard players remove #loop_id temporal_tower_team_id 1

execute if score #loop_id temporal_tower_team_id matches 1.. run function temporal_tower:utility/loop_remove_teams

execute if score #loop_id temporal_tower_team_id matches 0 run scoreboard players set @e[tag=temporal_tower_team_brain,limit=1] temporal_tower_team_id 1