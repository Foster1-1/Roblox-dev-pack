---
name: security-economy
description: Build and review Roblox security-sensitive economy systems. Use for currency, inventory, DataStores, trading, purchases, rewards, anti-dupe logic, RemoteEvent validation and rate limits, server authority, receipt handling, and exploit-resistant progression.
---

# Roblox security and economy

## Goal

Protect valuable game state while keeping the player loop fair. Anything that grants, spends, trades, saves or purchases value is server-authoritative. Exploiters show up the day you trend.

Reference implementation: `../../templates/roblox-project/src/server/Lib/RemoteGuard.luau` (validation + per-player token-bucket rate limits) and `Services/Receipts.luau` (idempotent purchases). Background: playbook ch. 08.

## High-risk surfaces

- Currency and premium currency.
- Inventory, pets, skins, tools, boosts, quest rewards.
- Trading, gifting, crafting, upgrades, prestige, loot rolls.
- Developer product receipts and pass checks.
- Daily rewards, streaks, event rewards, group rewards.
- Client remotes that request grants, damage, teleport, placement or progression.

## Server authority rules

- Calculate rewards on the server. Validate eligibility on the server. Store canonical balances and inventory on the server.
- Client UI is display and intent only.
- Idempotency for purchases and valuable grants.
- Reject malformed, replayed, impossible or too-frequent requests. Exploiters send wrong types, `NaN`, `inf`, huge numbers, negative quantities, other players' item IDs and hundreds of calls a second.

## Remote validation checklist (every remote)

1. **Type** of every argument (`typeof`), and table shapes.
2. **Finite numbers** (reject `NaN` and `±inf`: `x == x and math.abs(x) ~= math.huge`) and **ranges** (integers where integers are expected).
3. **Ownership**: the item/plot/pet belongs to this player.
4. **Distance**: the player's character is actually near the target.
5. **Cooldown / state**: the action is allowed now (alive, not stunned, round active).
6. **Rate limit**: per player, per remote, token bucket. Log and drop excess; kick only on extreme abuse.

## Movement-critical games

For fighting, chases and shooters, consider **Server Authority** (full release in 2026): the server runs authoritative physics and rejects invalid client movement, with client prediction and rollback. It handles simple single-assembly mechanisms best; prototype multi-part physics such as ragdolls early (playbook ch. 08). Without it, validate positions server-side (speed and teleport checks against elapsed time).

## Items and trading

- **Every rare or tradeable item gets a server-generated UUID** (`HttpService:GenerateGUID(false)`) stored in the owner's profile.
- Trades run only while both players are session-locked on the same server: a server-owned trade session, items locked while pending, both parties confirm the exact final offer, ownership re-validated immediately before commit, swap atomically, save both profiles, then release.
- Log valuable trades and grant paths for later investigation.
- Watch economy events: if sources outrun sinks week over week, inflation is coming (`analytics-telemetry`).

## Receipts

`ProcessReceipt` is called again for any receipt you haven't confirmed. Grant only once: record the `PurchaseId` in the profile and return `PurchaseGranted` only after that record is saved. The template's `Receipts.luau` implements this with ProfileStore (`datastore-persistence`).

## Review workflow

1. `script_grep` for remotes (`OnServerEvent`, `OnServerInvoke`), currency names, DataStore usage, `ProcessReceipt`, and grant functions.
2. Read every script that touches value.
3. Inspect relevant instances (`search_game_tree`, `inspect_instance`).
4. Map source-to-sink flow before patching.
5. Playtest purchase-free paths and check console errors.
6. Run `brick-by-brick/scripts/slop_check.luau`: its code section flags server scripts that never type-check client input.

## Output

- Assets or values protected.
- The trust boundary.
- Server validation rules per remote.
- Abuse cases prevented.
- Remaining risks and manual purchase tests still needed.

## Next

Verify the protected flows with `playtest-qa`, and confirm the save path with `datastore-persistence`.
