---
name: luau-architecture
description: Design, inspect, and refactor Roblox Luau game architecture. Use for ModuleScript/service boundaries, client-server flow, RemoteEvents/RemoteFunctions, ReplicatedStorage organization, bootstrap/lifecycle, reusable systems, script placement, typing, and safe Studio MCP code-edit workflows.
---

# Roblox Luau architecture

## Goal

Keep game code modular, strictly typed, server-authoritative, and easy to extend. Inspect existing scripts before changing architecture.

Reference implementation: `../../templates/roblox-project/` (Rojo layout, bootstrap loader, services). Background: playbook ch. 08.

## Workflow

1. Confirm the session (`list_roblox_studios`, `get_studio_state`) and where code lives: in a Rojo project, `src/` on disk is the source of truth (`studio-workflow`).
2. Locate code with `script_search` / `script_grep` (or search `src/`).
3. Read relevant scripts before editing.
4. Edit (`multi_edit`, or the files on disk under Rojo).
5. Playtest with `start_stop_play`; check `get_console_output` for regressions.

## Placement rules

- Authoritative game logic in `ServerScriptService` (server-owned modules).
- Shared constants, types, config, remote definitions and pure helpers in `ReplicatedStorage`.
- Player input, camera, local-only UI and visual prediction in client scripts.
- Workspace scripts rare and intentional; prefer services that manage tagged instances (`CollectionService`) or configured folders.
- One `Config` module for every tuning number (prices, timers, drop rates).

## Lifecycle

Use the bootstrap pattern from the template:

- Each service is a ModuleScript returning a table with optional `Init()` and `Start()`.
- The bootstrap requires every service, calls all `Init()` (no yielding, no calls into other services), then all `Start()`.
- Player-dependent logic runs only after that player's data has loaded (`PlayerData.OnLoaded`), never directly on `PlayerAdded`.
- Don't start new projects on Knit: it has been archived since July 2024, and its runtime lookups fight static typing.

## Typing

- `--!strict` at the top of every module; `.luaurc` with `"languageMode": "strict"`.
- Export types from the module that owns the data (`export type Profile = {...}`).
- Avoid `any` at trust boundaries; type-check remote payloads at runtime too (types vanish at runtime).

## Remote boundaries

- Treat every client payload as untrusted. Validate type, range, finiteness, ownership, distance and cooldown on the server (`RemoteGuard` in the template).
- Prefer narrow remotes with explicit action names. Consider a schema-based networking library (BlinkBlox, ByteNet) for typed, rate-limited packets.
- Rate-limit every player-triggered remote that touches economy, inventory, combat or placement.
- RemoteFunctions sparingly; never invoke the client from the server and wait on it.
- The client never decides currency, inventory, ownership, damage, quest completion or purchase grants.

## Prefer deep modules

Aim for **deep** modules: a lot of behavior behind a small, stable interface. A **shallow** module, whose interface is nearly as complex as its implementation, earns its keep only if it hides real complexity.

- **Interface** = everything a caller must know: the signature *plus* invariants, ordering, error modes, and which side (client/server) may call it. A remote's contract is part of its interface.
- **Deletion test:** imagine deleting a module. If complexity vanishes, it was a pass-through: inline it. If the same complexity reappears across several call sites, it was earning its keep: keep it and deepen it.
- **Locality:** put related behavior and its valuable-state rules in one module, so a change, a bug, or the knowledge to reason about it lives in one place, not scattered across a LocalScript, a server Script and three constants files.
- One adapter is a hypothetical seam; two is a real one. Don't build indirection for a single implementation.

Name seams after the game's vocabulary ("CoinEconomy", "QuestTracker"), not "Handler" or "Manager".

## Libraries (2026)

- UI: Fusion or Vide (React-Lua if the team knows React). Avoid legacy Roact.
- Entities: Jecs (ECS) only for thousands of simulated entities.
- Data: ProfileStore (`datastore-persistence`).
- Packages: Wally; some newer ones via pesde. Pin tools with Rokit.

## Refactor output

When proposing or making architecture changes, include:

- Current script locations and responsibilities.
- Proposed module/service boundaries.
- Remote contract changes.
- Migration steps, one safe change per commit.
- Playtest and console checks for each step.

## Next

Land the work one safe change at a time and verify each with `playtest-qa`. For valuable-state modules, review the trust boundary with `security-economy`; for saves, `datastore-persistence`.
