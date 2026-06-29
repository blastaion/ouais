# ============================================================
# TEMPORAL TOWER - INSTANCE COMPLETION
# Called by: instance systems on dungeon completion
# Context  : Executed AS a member of the completing team
# ============================================================

data modify storage temporal_tower:temp release set value {slot_id:0}
execute store result storage temporal_tower:temp release.slot_id int 1 run scoreboard players get @s temporal_tower_team_id

function temporal_tower:instance/release_slot_macro with storage temporal_tower:temp release