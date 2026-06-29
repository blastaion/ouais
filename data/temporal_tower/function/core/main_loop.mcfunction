# ============================================================
# TEMPORAL TOWER - MAIN TICK LOOP (20 Hz)
# Called by: data/temporal_tower/tags/functions/tick.json
# Trigger  : #minecraft:tick (every game tick)
# ============================================================
# Flow overview:
#   CASE 1 -> Solo player (no team, not being processed) -> find_team
#   CASE 2 -> Player with a pre-made team (no instance yet) -> check_custom_team
#
# "Hub zone" is defined as a 3-block radius around (100, 100, 100).
# Adjust the coordinates below to match your actual hub location.
# ============================================================

# ── Safety: ensure every hub-area player has their instance score ──
execute in minecraft:overworld as @a[x=100,y=100,z=100,distance=..3] unless score @s temporal_tower_has_instance = @s temporal_tower_has_instance run scoreboard players set @s temporal_tower_has_instance 0

# ── Brain guard: abort everything if the brain entity is missing ───
# (handles the edge case where the brain is accidentally killed)
execute if entity @e[tag=temporal_tower_team_brain,limit=1] run scoreboard players set #global temporal_tower_brain_missing 0
execute unless entity @e[tag=temporal_tower_team_brain,limit=1] run scoreboard players add #global temporal_tower_brain_missing 1
execute if score #global temporal_tower_brain_missing matches 1 run tellraw @a[gamemode=creative] {"text":"[Temporal Tower] CRITICAL: Brain entity missing. Run the load function to restore it.","color":"red"}
execute unless entity @e[tag=temporal_tower_team_brain,limit=1] run return 0

# ── CASE 1: Solo matchmaking ───────────────────────────────────────
# Target: players inside the hub zone with NO team and NOT already being processed
execute in minecraft:overworld as @a[x=100,y=100,z=100,distance=..3,team=,tag=!temporal_tower_player_processing] at @s run function temporal_tower:team/find_team

# ── CASE 2: Pre-made group routing ────────────────────────────────
# Target: players inside the hub zone who HAVE a non-TT team and have no instance yet
# Note: "team=!" matches players who have ANY team assigned (opposite of "team=" which matches none)
#execute in minecraft:overworld as @a[x=100,y=100,z=100,distance=..3, team=!,scores={temporal_tower_has_instance=0}, tag=!temporal_tower_player_processing] at @s run function temporal_tower:team/check_custom_team
execute in minecraft:overworld as @a[x=100,y=100,z=100,distance=..3,team=!,scores={temporal_tower_has_instance=0},tag=!temporal_tower_player_processing,tag=!temporal_tower_has_team] at @s run function temporal_tower:team/check_custom_team