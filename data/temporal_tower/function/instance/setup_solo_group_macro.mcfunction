# ============================================================
# TEMPORAL TOWER - MACRO: SOLO INSTANCE SETUP OR JOIN
# Called by: instance/setup_solo_group.mcfunction
# Context  : macro arg = {slot_id: <int>}
# ============================================================

# ── CASE A: pas d'instance → enregistrer l'offset et téléporter ─
data modify storage temporal_tower:temp instance.z set from storage temporal_tower:slots free[0]
data remove storage temporal_tower:slots free[0]

# ── CASE A+B: téléporter ─────────────────────────────────────
$scoreboard players operation #tp_z temporal_tower_slot_offset = #solo_$(slot_id) temporal_tower_slot_offset
$execute if score #solo_$(slot_id) temporal_tower_has_instance matches 1 run function temporal_tower:instance/teleport_to_slot

# ── Debug ────────────────────────────────────────────────────
$execute if score #global temporal_tower_debug matches 1 run tellraw @a {"text":"[DEBUG setup_solo_group_macro] slot=$(slot_id) z=$(z)","color":"dark_gray"}