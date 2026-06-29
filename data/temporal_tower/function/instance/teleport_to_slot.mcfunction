# ============================================================
# TEMPORAL TOWER - TELEPORT TO SLOT
# Called by: instance/setup_solo_group_macro.mcfunction
# Context  : Executed AS the player
# ============================================================

data remove storage temporal_tower:temp tp
data modify storage temporal_tower:temp tp set value {z:0}
execute store result storage temporal_tower:temp tp.z int 1 run scoreboard players get #tp_z temporal_tower_slot_offset

function temporal_tower:instance/teleport_to_slot_macro with storage temporal_tower:temp tp