# ========================================================
# TEMPORAL TOWER - SOLO MATCHMAKING ROUTINE
# ========================================================

tellraw @a {"text":"[DEBUG 1] Entrée dans find_team","color":"gray"}

# 1. Sécurités de base et tags
execute unless score @s temporal_tower_team_id = @s temporal_tower_team_id run scoreboard players set @s temporal_tower_team_id 1
tag @s add temporal_tower_player_processing

# 2. Récupération de l'ID du Brain
scoreboard players operation @s temporal_tower_team_id = @e[tag=temporal_tower_team_brain,limit=1] temporal_tower_team_id

# DEBUG SCOREBOARD : On vérifie ce que le joueur a VRAIMENT sur lui
tellraw @a ["",{"text":"[DEBUG 1.5] Score de @s : ","color":"yellow"},{"score":{"name":"@s","objective":"temporal_tower_team_id"},"color":"aqua"}]

# 3. Reset du compteur
function temporal_tower:team/reset_count

# 4. INITIALISATION ET SÉCURISATION DU TYPAGE
data remove storage temporal_tower:temp matchmaking
data modify storage temporal_tower:temp matchmaking set value {target_id:0}

# 5. STOCKAGE DE LA VALEUR
execute store result storage temporal_tower:temp matchmaking.target_id int 1 run scoreboard players get @s temporal_tower_team_id

# DEBUG STORAGE : On force l'affichage du NBT généré pour voir s'il est vide ou pas !
tellraw @a ["",{"text":"[DEBUG 1.8] Contenu du Storage NBT : ","color":"yellow"},{"nbt":"matchmaking","storage":"temporal_tower:temp","interpret":false}]

# Debug print juste avant l'appel
tellraw @a {"text":"[DEBUG 2] Lancement de la macro check_team_size avec le storage ci-dessus...","color":"gray"}

# 6. Appel de la macro
function temporal_tower:team/check_team_size with storage temporal_tower:temp matchmaking





# If Player has no score, set 1 by default
# scoreboard players set @s temporal_tower_team_id 1

# Query the centralized brain to copy the current target queue ID onto the player
# execute if entity @e[tag=temporal_tower_team_brain,limit=1] run scoreboard players operation @s temporal_tower_team_id = @e[tag=temporal_tower_team_brain,limit=1] temporal_tower_team_id

# We are processing the player so we don't need it in the main_loop
# tag @s add temporal_tower_player_processing

# Reset sizing calculation
# function temporal_tower:team/reset_count

# Initialize the storage object structure
# data modify storage temporal_tower:temp matchmaking set value {target_id:1}

# Store scoreboard value into the pre-made NBT path
# execute store result storage temporal_tower:temp matchmaking.target_id int 1 run scoreboard players get @s temporal_tower_team_id

# Debug print
# execute if score #global temporal_tower_debug matches 1 run tellraw @a {"text":"[DEBUG 2] Launching check_team_size macro...","color":"gray"}

# Call the conditional macro using the player's internal variables
# function temporal_tower:team/check_team_size with storage temporal_tower:temp matchmaking