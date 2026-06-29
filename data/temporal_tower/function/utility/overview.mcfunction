# ============================================================
# TEMPORAL TOWER - UTILITY: LIVE INFRASTRUCTURE OVERVIEW
# Called by: operator -> /function temporal_tower:utility/overview
# Context  : Executed AS the calling player (@s)
# ============================================================
# Prints a live snapshot of the TT system state to the caller only.
# ============================================================

# ── Header ───────────────────────────────────────────────────
tellraw @s {"text":"\n══════════ [TEMPORAL TOWER — OVERVIEW] ══════════","color":"gold","bold":true}

# ── Brain status ─────────────────────────────────────────────
execute if entity @e[tag=temporal_tower_team_brain,limit=1] run tellraw @s ["",{"text":"  [Brain]  ","color":"yellow"},{"text":"Status: ","color":"white"},{"text":"ONLINE","color":"green","bold":true},{"text":"  |  Next slot index: ","color":"white"},{"score":{"name":"@e[tag=temporal_tower_team_brain,limit=1]","objective":"temporal_tower_team_id"},"color":"aqua","bold":true}]

execute unless entity @e[tag=temporal_tower_team_brain,limit=1] run tellraw @s ["",{"text":"  [Brain]  ","color":"yellow"},{"text":"Status: ","color":"white"},{"text":"OFFLINE — run load_server to restore","color":"red","bold":true}]

# ── Debug mode ───────────────────────────────────────────────
execute if score #global temporal_tower_debug matches 1 run tellraw @s ["",{"text":"  [Debug] ","color":"yellow"},{"text":"Mode: ","color":"white"},{"text":"ENABLED","color":"green","bold":true}]

execute if score #global temporal_tower_debug matches 0 run tellraw @s ["",{"text":"  [Debug] ","color":"yellow"},{"text":"Mode: ","color":"white"},{"text":"DISABLED","color":"gray"}]

# ── Size counter (last computed value) ───────────────────────
tellraw @s ["",{"text":"  [Calc]  ","color":"yellow"},{"text":"Last #current_size: ","color":"white"},{"score":{"name":"#current_size","objective":"temporal_tower_player_count"},"color":"aqua"}]

# ── Caller's team ─────────────────────────────────────────────
#tellraw @s ["",{"text":"  [Team]  ","color":"yellow"},{"text":"Minecraft team: ","color":"white"},{"nbt":"Team","entity":"@s","color":"aqua"},{"text":"  |  TT has_team tag: ","color":"white"},{"nbt":"Tags","entity":"@s","color":"yellow"}]

# ── Caller's personal state ───────────────────────────────────
tellraw @s ["",{"text":"  [You]   ","color":"yellow"},{"text":"has_instance: ","color":"white"},{"score":{"name":"@s","objective":"temporal_tower_has_instance"},"color":"light_purple"},{"text":"  |  team_id: ","color":"white"},{"score":{"name":"@s","objective":"temporal_tower_team_id"},"color":"light_purple"},{"text":"  |  has_team tag: ","color":"white"},{"nbt":"Tags","entity":"@s","color":"yellow"}]

# ── Footer ───────────────────────────────────────────────────
tellraw @s {"text":"═════════════════════════════════════════════\n","color":"gold","bold":true}
