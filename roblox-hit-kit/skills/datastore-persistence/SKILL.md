---
name: datastore-persistence
description: Design, implement, and review Roblox player-data persistence with ProfileStore or DataStores. Use for save/load schemas, migrations, session locking, autosave, player-leave and shutdown saves, idempotent purchase receipts, offline messages, rollback-safe state, and data-loss debugging.
---

# Roblox data persistence

## Goal

Save player progress reliably without corrupting, duplicating or losing valuable state. **Lost progress is a lost player.**

Reference implementation: `../../templates/roblox-project/src/server/Services/PlayerData.luau` (ProfileStore sessions) and `Services/Receipts.luau` (idempotent `ProcessReceipt`). Background: playbook ch. 08.

## Use ProfileStore

ProfileStore (the successor to ProfileService) is the default for player data. Verify the API against the version you install; as documented in Dec 2026 it provides:

- **Session locking**: one server owns a profile at a time, so the same player can't load on two servers and duplicate items.
- `ProfileStore.New(storeName, template)` and `store:StartSessionAsync(key, { Cancel = ... })`; cancel when the player leaves before loading finishes.
- `profile:Reconcile()` to fill new template fields into old data; `profile:AddUserId(userId)` for data-privacy requests; `profile.OnSessionEnd` to kick a player whose session was taken.
- **Autosave every 300 s**, plus saves on session end.
- `profile.LastSavedData`: what actually reached the DataStore. Use it to confirm a write (receipts).
- `OnSave` / `OnLastSave` / `OnAfterSave` signals, and `MessageAsync` to send data to a player who isn't online.

Raw DataStores only for global data (an `OrderedDataStore` leaderboard) and things ProfileStore doesn't cover.

## Schema rules

- Store compact canonical state, not UI state.
- Include `schemaVersion`; write migrations that handle old, missing or partial data.
- Defaults in one template table.
- Validate loaded data before using it.
- Transient match/session state stays out of the profile.
- Rare or tradeable items are records with a server-generated UUID, not counters.

## Purchases: idempotent `ProcessReceipt`

Roblox re-invokes `ProcessReceipt` for every receipt you haven't confirmed, including after server crashes.

1. Profile not loaded on this server → `NotProcessedYet`.
2. `PurchaseId` already in the profile's purchase log **and** in `LastSavedData` → `PurchaseGranted` (don't grant again).
3. Otherwise: grant, record the `PurchaseId`, request a save, wait until `LastSavedData` contains it, then `PurchaseGranted`. On timeout → `NotProcessedYet`.
4. Cap the purchase log (keep the last ~50–100 IDs).

## Valuable state

Currency, premium currency, inventory, pets, cosmetics, boosts, quest progress, achievements, receipt-granted items, trades and gifts, streaks and time-gated rewards. Streaks get a grace day (playbook ch. 05): losing a streak to a save bug is the worst kind of loss.

## Review workflow

1. `script_grep` for `DataStore`, `UpdateAsync`, `SetAsync`, `GetAsync`, `ProfileStore`, `ProcessReceipt`, save, load.
2. Read every persistence script.
3. Map load → mutate → save → shutdown.
4. Patch, then playtest join → change → leave → rejoin, and check `get_console_output`.
5. In Studio, enable API access to DataStores for testing only on a test place.

## Output

- Profile schema and version.
- Save/load flow and session locking.
- Migration plan.
- Failure modes handled (load fail, session stolen, shutdown, receipt retry).
- Manual tests still needed in published, multi-server conditions.

## Next

Harden the save path against exploits with `security-economy`, then verify saves survive rejoin and shutdown with `playtest-qa`.
