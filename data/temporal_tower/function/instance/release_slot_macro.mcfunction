# ============================================================
# TEMPORAL TOWER - MACRO: RELEASE A SLOT BACK TO THE FREE POOL
# Called by: instance/complete.mcfunction
# Context  : macro arg = {slot_id: <int>}
# ============================================================

# ── Retrieve the Z offset stored on the slot's pseudo-player ─
$execute store result storage temporal_tower:temp release.z int 1 run scoreboard players get #solo_$(slot_id) temporal_tower_slot_offset

# ── Return the offset to the free slot list ──────────────────
$data modify storage temporal_tower:slots free append from storage temporal_tower:temp release.z

# ── Reset the pseudo-player for this slot ───────────────────
$scoreboard players set #solo_$(slot_id) temporal_tower_has_instance 0
$scoreboard players set #solo_$(slot_id) temporal_tower_slot_offset 0

# ── Debug ────────────────────────────────────────────────────
$execute if score #global temporal_tower_debug matches 1 run tellraw @a {"text":"[DEBUG release_slot_macro] Slot $(slot_id) released","color":"dark_gray"}