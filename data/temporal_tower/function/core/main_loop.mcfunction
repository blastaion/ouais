# ========================================================
# TEMPORAL TOWER - CONTINUOUS MAIN TICK LOOP (20Hz)
# ========================================================

# Initialize the instance tracking score for any player entering the hub area
execute in minecraft:overworld as @a[x=100,y=100,z=100,distance=..3] unless score @s temporal_tower_has_instance = @s temporal_tower_has_instance run scoreboard players set @s temporal_tower_has_instance 0

# CASE 1: Matchmaking for solo players (Players entering the hub with no team assigned)
execute in minecraft:overworld as @a[x=100,y=100,z=100,distance=..3,team=,tag=!temporal_tower_player_processing] at @s run function temporal_tower:team/find_team

# CASE 2: Processing premade groups (Players who already have a team but no active instance)
execute in minecraft:overworld as @a[x=100,y=100,z=100,distance=..3,team=!,scores={temporal_tower_has_instance=0}] at @s run function temporal_tower:team/check_custom_team