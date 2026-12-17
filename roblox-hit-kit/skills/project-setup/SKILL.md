---
name: project-setup
description: Scaffold a new Roblox game repo for AI-assisted development: Git, Rojo, Rokit, Wally, Selene, StyLua, strict Luau, a short CLAUDE.md, a bootstrap loader and production-ready service modules (player data, receipts, remote validation, telemetry, feel). Use when starting a Roblox project or moving an existing place into Git.
---

# Roblox project setup

## Goal

A repo where code lives in Git, Studio stays the home of geometry, the agent can see and test the live game through Studio MCP, and the risky systems (saves, purchases, remotes, analytics) start correct.

Template: `../../templates/roblox-project/` (from this skill's folder). Background: playbook ch. 08.

## Steps

1. **Copy the template** into the new repo folder (everything inside `templates/roblox-project/`, including the dotfiles). Replace `my-game` in `default.project.json`, `wally.toml` and `CLAUDE.md` with the game's slug.
2. **Tools** (needs Rokit installed on the machine):
   - `rokit install` (Rojo is pinned in `rokit.toml`);
   - `rokit add UpliftGames/wally`, `rokit add Kampfkarren/selene`, `rokit add JohnnyMorganz/StyLua`, `rokit add lune-org/lune` (each pins the latest release);
   - check the pinned versions against each tool's releases page; don't trust a version number from memory.
3. **ProfileStore:** download `ProfileStore.luau` from its official source (madstudioroblox.github.io/ProfileStore links the GitHub release) into `src/server/Vendor/`. Read it before committing; it's third-party code.
4. **Packages:** `wally install` once `wally.toml` lists any dependencies (it starts empty).
5. **Place IDs:** put the real place ID(s) in `servePlaceIds` in `default.project.json`, so Rojo refuses to sync into any other place.
6. **Sync:** `rojo serve`, then connect from the Rojo Studio plugin. Rojo manages only the folders in the project file; everything else in the place (maps, lighting) stays as you built it, because every managed service has `$ignoreUnknownInstances: true`.
7. **Studio MCP:** in Studio, *Assistant › … › Manage MCP Servers › Enable Studio as MCP server*, then connect Claude Code. Check with `list_roblox_studios` and `get_studio_state`.
8. **Smoke test:** press Play through MCP. The console should show the bootstrap's `[Server] started N services` and `[Client] started N controllers` lines with no errors.
9. **Lint and format:** `selene src` and `stylua --check src`.
10. **First commit.** Then hand over to `brick-by-brick` (brick 0 is now mostly done) or straight to the first feature.

## What the template contains

| Path | What it is |
|---|---|
| `CLAUDE.md` | Short project memory: layout, rules, the "never" list |
| `default.project.json` | Rojo partial management with `$ignoreUnknownInstances` and `servePlaceIds` |
| `rokit.toml`, `wally.toml`, `selene.toml`, `stylua.toml`, `.luaurc` | Toolchain, strict mode |
| `src/server/init.server.luau` | Bootstrap: requires every service, `Init()` all, then `Start()` all |
| `src/server/Services/PlayerData.luau` | ProfileStore sessions, reconcile, kick on session loss, `OnLoaded` hook |
| `src/server/Services/Receipts.luau` | Idempotent `ProcessReceipt` confirmed against `LastSavedData` |
| `src/server/Services/Telemetry.luau` | Deduplicated onboarding funnel, journeys, economy events |
| `src/server/Lib/RemoteGuard.luau` | Server-side argument validation + per-player token-bucket rate limits |
| `src/client/init.client.luau` | Client bootstrap for controllers |
| `src/client/Controllers/FeelController.luau` | Client-predicted sound, pitch steps, haptics and UI punch |
| `src/shared/Config.luau` | Every tuning number in one place |

## Rules for the agent in this repo

- Edit Luau in `src/`, not in Studio. Studio edits to synced scripts are overwritten by the next sync.
- `--!strict` in every new module.
- New services go in `src/server/Services/` and follow the `Init`/`Start` shape; they're picked up automatically.
- The server decides value; validate every remote through `RemoteGuard`.
- Numbers go in `Config.luau`.
- Look up an API on create.roblox.com before using it.

## Output

- The repo tree created, tool versions pinned, the smoke-test console output, and anything left for the owner (ProfileStore download, place ID, Studio plugin).
