# ============================================================
# TEMPORAL TOWER - MACRO: TELEPORT TO SLOT
# Context  : macro arg = {z: <int>}
# ============================================================

$tp @s 0 0 $(z)
$execute if score #global temporal_tower_debug matches 1 run tellraw @a {"text":"[DEBUG teleport_to_slot] Teleported to 0 0 $(z)","color":"dark_gray"}