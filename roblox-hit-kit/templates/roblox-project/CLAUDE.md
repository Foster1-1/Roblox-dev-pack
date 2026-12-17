# my-game

<One sentence: what the player does, what they get, what it builds toward.>

## Layout

- `src/server/` → `ServerScriptService.Server` (Script). `Services/*` are auto-loaded by `init.server.luau`: every module may export `Init()` (no yielding, no calls into other services) and `Start()`.
- `src/server/Lib/` shared server code (`RemoteGuard`). `src/server/Vendor/` third-party modules (`ProfileStore.luau`).
- `src/client/` → `StarterPlayerScripts.Client`. `Controllers/*` auto-loaded the same way.
- `src/shared/` → `ReplicatedStorage.Shared`. `Config.luau` holds every tuning number.
- Geometry, terrain, lighting and UI art live in the Studio place, not in Git. Rojo only manages the folders above.

## Rules

- Edit Luau in `src/`; never edit synced scripts inside Studio (the next sync overwrites them).
- `--!strict` at the top of every module.
- The server decides currency, items, damage, outcomes and purchases. Every remote goes through `RemoteGuard` (types, ranges, ownership, distance, rate limits).
- Player data only through `PlayerData`; act on a player only after `PlayerData.OnLoaded`.
- Developer products only through `Receipts.Register`; never grant outside `ProcessReceipt`.
- Analytics only through `Telemetry`; never log inside loops; no personal data in custom fields.
- Feedback for the player's own actions plays on the client immediately (`FeelController`); outcomes wait for the server.
- Numbers go in `Config.luau`. Mirror economy numbers in `studio/economy.json` and run `pacing.py` after changes.
- Look up a Roblox API on create.roblox.com before using it. Deprecated APIs are bugs.
- One feature at a time: build → press Play through Studio MCP → read the console → next.

## Never

- Trust the client for value.
- R6 avatars (the game targets the US 18+ DevEx rate: R15 Only).
- Paid random items without odds and `PolicyService` checks; random rewards for ads; rewards for watching a feed.
- Pop-ups, menus or shop prompts before the player's first win.
- <game-specific scope traps: features this game must never grow>

## Session handoff

End each session by appending to `studio/ledger.md`: what changed, what's next, anything broken. If a change breaks the game twice, `git revert` to the last good commit and take a smaller step.
