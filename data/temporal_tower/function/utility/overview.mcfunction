# ========================================================
# TEMPORAL TOWER - DEBUG: LIVE INFRASTRUCTURE OVERVIEW
# ========================================================

# Header
tellraw @s {"text":"\n========= [TEMPORAL TOWER OVERVIEW] =========","color":"gold","bold":true}

# 1. Global Brain Status
tellraw @s ["",{"text":"[Brain] Current Target Team ID: ","color":"yellow"},{"score":{"name":"@e[tag=temporal_tower_team_brain,limit=1]","objective":"temporal_tower_team_id"},"color":"aqua","bold":true}]

# 2. Temporary Calculation Data
tellraw @s ["",{"text":"[Calc] Last Calculated Team Size (#current_size): ","color":"yellow"},{"score":{"name":"#current_size","objective":"temporal_tower_player_count"},"color":"aqua"}]

# 3. Your Personal Status
tellraw @s ["",{"text":"[Player] Your Current Instance State: ","color":"yellow"},{"score":{"name":"@s","objective":"temporal_tower_has_instance"},"color":"light_purple"}]

# Footer
tellraw @s {"text":"===========================================\n","color":"gold","bold":true}