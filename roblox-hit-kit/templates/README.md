# Templates

## `roblox-project/`

A starting repo for an AI-assisted Roblox game. The `project-setup` skill walks through it; the short version:

```bash
cp -r templates/roblox-project my-game && cd my-game
git init
rokit install                       # Rojo is pinned
rokit add UpliftGames/wally         # pins the latest
rokit add Kampfkarren/selene
rokit add JohnnyMorganz/StyLua
# put ProfileStore.luau in src/server/Vendor/ (official source: madstudioroblox.github.io/ProfileStore)
rojo serve                          # then connect from the Rojo plugin in Studio
```

Then in Studio: *Assistant › … › Manage MCP Servers › Enable Studio as MCP server*, connect Claude Code, press Play. The output should show `[Server] started N services` and `[Client] started N controllers`.

| File | Purpose |
|---|---|
| `CLAUDE.md` | Short project memory for the agent: layout, rules, the "never" list |
| `default.project.json` | Rojo partial management. `$ignoreUnknownInstances` keeps hand-built Studio content safe. `servePlaceIds: [0]` only allows unpublished places: replace it with your place ID(s) after publishing |
| `rokit.toml`, `wally.toml`, `selene.toml`, `stylua.toml`, `.luaurc` | Toolchain and strict mode |
| `src/server/init.server.luau` | Bootstrap: `Init()` all services, then `Start()` all |
| `src/server/Services/PlayerData.luau` | ProfileStore sessions, schema + migration, UUID items, `OnLoaded` |
| `src/server/Services/Receipts.luau` | Idempotent `ProcessReceipt`, confirmed against `LastSavedData` |
| `src/server/Services/Telemetry.luau` | Onboarding funnel (first session only, deduplicated), journeys, progression, economy with aggregation |
| `src/server/Services/Coins.luau` | **Example** wiring all of the above. Delete it with `Config.Coins` |
| `src/server/Lib/RemoteGuard.luau` | Argument validators + per-player token-bucket rate limits for RemoteEvents |
| `src/server/Vendor/` | Third-party modules you download and read yourself (ProfileStore) |
| `src/client/init.client.luau` | Client bootstrap |
| `src/client/Controllers/FeelController.luau` | Client-predicted sound, pitch steps, haptics and UI punch |
| `src/shared/Config.luau` | Every tuning number |

**Status:** written against the Roblox and ProfileStore docs as of 17 Dec 2026 (see `VERIFICATION.md`). Not yet run in a live place: run `selene src`, open the place, and read the console before building on it.
