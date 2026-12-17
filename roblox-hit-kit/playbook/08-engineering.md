# 08 · Engineering

Everything here is implemented in [`templates/roblox-project/`](../templates/roblox-project/). The `project-setup` skill scaffolds it into a new repo.

## Toolchain

- **Code lives in Git, not only in Studio.** Rojo syncs `src/` into Studio; geometry, terrain and lighting stay in Studio ("partial management"). Set `"$ignoreUnknownInstances": true` on every service Rojo touches so it never deletes what you built by hand, and set `servePlaceIds` so you can't sync into the wrong place.
- **Versions.** Rojo's latest release is **7.7.1** [R7] [VERIFIED 2026-12-17]. Pin every tool with **Rokit** (`rokit add <tool>` pins the latest); packages with **Wally** (some newer packages, such as BlinkBlox, ship through **pesde** instead); lint with **Selene**, format with **StyLua**, script tasks with **Lune**.
- **Type-check everything:** `--!strict` at the top of every module, with Luau's new type solver (general release announced on the DevForum [VERIFY date]).
- Studio's built-in Script Sync is an alternative to Rojo [VERIFY current status].

## The AI agent workflow

- **Connect the agent to Studio.** In Studio: *Assistant › … › Manage MCP Servers › Enable Studio as MCP server*, then connect Claude Code [D16] [VERIFIED 2026-12-17]. The agent can then read the live instance tree, run Luau and drive playtests.
- **The official tool set** [D16] [VERIFIED 2026-12-17]:

  | Area | Tools |
  |---|---|
  | Scripts | `script_read`, `script_search`, `script_grep`, `multi_edit` |
  | Scene | `search_game_tree`, `inspect_instance`, `execute_luau`, `get_studio_state` |
  | Playtest | `start_stop_play`, `get_console_output`, `screen_capture`, `character_navigation`, `user_keyboard_input`, `user_mouse_input` |
  | Generation | `generate_mesh`, `generate_material`, `generate_procedural_model`, `generate_animation`, `generate_avatar`, `wait_job_finished` |
  | Assets | `search_asset`, `insert_asset`, `upload_image`, `store_image` |
  | Places & sessions | `list_roblox_studios`, `list_place`, `open_place`, `save_place`, `close_place` |
  | Other | `http_get`, `subagent`, `skill`, `submit_feedback` |

  There is **no `set_active_studio` tool**, although some older skills call one. With several Studio windows open, follow what `list_roblox_studios` returns [VERIFY targeting behavior].
- **Keep `CLAUDE.md` short:** folder layout, `--!strict`, naming, and hard "never" rules. A template is in `templates/roblox-project/CLAUDE.md`.
- **Put deep rules in skills,** which is what this kit is. Unguided agents tend to write client-trusting shop code, deprecated animation calls and particle rates that crash phones.
- **Third-party skills and plugins can run code on your machine.** Read every `SKILL.md` and script before installing one, this kit included.
- **Persistent memory.** Keep a Markdown vault (Obsidian or plain repo docs) of reusable systems (shops, rebirths, summons, data wrappers), live KPI logs, and **taste files** (palette, fonts, button style, high-CTR thumbnail references, banned "AI slop" traits). Game #2 pulls proven systems from it [S8].
- **End every session with a handoff note** (what changed, what's next). If the agent breaks something, `git revert` instead of arguing with broken code.

**Prompting rules** [S6][S7]:

1. One feature at a time: build → playtest → next. Never one-prompt a whole game.
2. Be specific about where and how big ("shop 6 studs right of spawn, facing the player, 2× character height").
3. Talk, don't type: voice dictation carries far more context.
4. Start big tasks with "before you start, ask me 5 questions".
5. Screenshots beat adjectives: give a reference UI and say "this layout, my theme".
6. For bugs, paste the exact red Output error.
7. Make the agent press Play and test its own work, then run repeated "fidelity passes" (check → improve).
8. Turn repeated tasks into skills.
9. For large work, use several agents (builder / tester / art / research) with non-overlapping areas.
10. High effort for architecture, low effort for button colors.
11. Never take the AI's first *idea*. Check whether a winning game with that concept already exists.

**What AI can't do:** tell you what players want *now* (a data question), make players come back (taste and updates), or get you onto Home (distribution) [S12]. AI is the baseline, not the edge.

## Architecture

- **Don't start new projects on Knit.** It has been archived (read-only) since 31 Jul 2024 [R4] [VERIFIED 2026-12-17], and its runtime service lookups work against static typing.
- **Pattern:** strictly typed ModuleScripts with direct `require()`, started by a small bootstrap that calls every service's `Init()` (no yielding, no cross-calls), then every `Start()`. Player hooks run only after the player's data has loaded. See `src/server/init.server.luau`.
- **Deep modules:** a lot of behavior behind a small interface. Name them after the game's vocabulary ("CoinEconomy", "QuestTracker"), not "Handler" or "Manager" (`luau-architecture` skill).
- **UI:** Fusion or Vide (or React-Lua if you already know React). Avoid legacy Roact.
- **ECS** (e.g., Jecs) only for games simulating thousands of entities.
- **TypeScript option:** roblox-ts + Flamework.

## Data: zero dupes, zero lost saves

**Saving is priority #1. Lost progress is a lost player.**

1. **Use ProfileStore** (the successor to ProfileService) instead of raw DataStores [R3] [VERIFIED 2026-12-17]. It session-locks profiles so the same player can't load on two servers and clone items, autosaves every 300 s, exposes `Profile.LastSavedData` (what actually reached the DataStore), `OnSave` / `OnLastSave` / `OnAfterSave` signals, and `MessageAsync` for sending data to offline players. Use raw `OrderedDataStore` only for global leaderboards. Template: `Services/PlayerData.luau`.
2. **Give every rare or tradeable item a server-generated UUID** (`HttpService:GenerateGUID(false)`). Trades run only while both players are session-locked on the same server: swap ownership atomically, save both profiles, then release. Reject any request that references an item the player doesn't own. Duplication exploits forced at least one 2025 mega-hit to disable trading for weeks [VERIFY].
3. **Make `ProcessReceipt` idempotent.** Roblox calls it again for any receipt you haven't confirmed. Template: `Services/Receipts.luau`.
   1. Profile not loaded on this server yet → return `NotProcessedYet`.
   2. `PurchaseId` already in the profile's purchase log **and** in `LastSavedData` → return `PurchaseGranted` without granting again.
   3. Otherwise grant, record the `PurchaseId`, ask ProfileStore to save, wait for `LastSavedData` to contain it, and only then return `PurchaseGranted`. On timeout, return `NotProcessedYet`; Roblox retries.

## Networking and anti-exploit

- **Never trust the client** for currency, damage, steals, purchases or cooldowns. Exploiters show up the day you trend.
- Exploiters can fire remotes hundreds of times a second with wrong types, `NaN`, huge numbers and other players' items. **Validate every argument on the server** (type, range, finiteness, ownership, distance, cooldown) and **rate-limit per player, per remote.** Template: `Lib/RemoteGuard.luau` (token bucket + validators).
- **Schema-based buffer networking.** **BlinkBlox** [R5] [VERIFIED 2026-12-17], a fork of Blink released 27 Sep 2026, generates typed client/server code from a schema with per-packet `Rate`/`Burst` token buckets, size caps, float quantization and a drop handler (`SetPacketDropHandler`); install via Rokit/pesde, not Wally. **ByteNet** [R6] is an alternative.
- **Server Authority** for movement-critical games (fighting, chases, shooters). It's in **full release for all games** [D22] [VERIFIED 2026-12-17]: the server runs authoritative physics and rejects invalid client movement, while the client predicts inputs and rolls back on misprediction.
  - Setup from the beta docs: `Workspace.AuthorityMode = Server`, with `NextGenerationReplication`, `UseFixedSimulation`, `StreamingEnabled`, deferred `SignalBehavior` and the Input Action System for player scripts; simulation code bound with `RunService:BindToSimulation`; inputs through `InputAction`s; predicted state kept in attributes (64 per instance) [VERIFY against the full-release post].
  - **Known limit:** it works best with simple, single-assembly mechanisms; complex ones (vehicles with suspension) currently play worse [D22]. **Ragdolls are multi-assembly. Prototype ragdoll knockback under Server Authority in week 1** before committing a fighting game to it.

## Analytics from day one

[VERIFIED 2026-12-17 against D13, D14, D15.]

| Call | Signature | Use |
|---|---|---|
| Onboarding funnel | `AnalyticsService:LogOnboardingFunnelStepEvent(player, step, stepName, customFields?)` | One step per first-session window (ch. 06) |
| Recurring funnel | `LogFunnelStepEvent(player, funnelName, funnelSessionId, step, stepName, customFields?)` | Shop flow, crafting, each match |
| Journey | `LogJourneyEvent(player, journeyName, nodeName, journeySessionId, customFields?)` | Branching paths (which class, which route). The journeys guide shows the session ID omitted for one-time journeys |
| Economy | `LogEconomyEvent(player, flowType, currencyType, amount, endingBalance, transactionType, itemSku?, customFields?)` | Sources vs sinks, to catch inflation early. `flowType` is `Enum.AnalyticsEconomyFlowType`; `transactionType` is an `Enum.AnalyticsEconomyTransactionType` name such as `IAP` |
| Progression | `LogProgressionEvent(player, progressionPathName, status, level?, levelName?, customFields?)` | Start / fail / complete (`status` is an `Enum.AnalyticsProgressionType`) |
| Custom | `LogCustomEvent(...)` | Anything else |

**Custom fields:** up to three, keyed `Enum.AnalyticsCustomFieldKeys.CustomField01.Name` … `CustomField03.Name`; values are strings; at most 8,000 unique value combinations; other keys are ignored [D28].

Rules from the docs:

- Funnel events **only fire from the server, in published games** (not the client, not Studio).
- Logging step 3 before steps 1–2 marks 1–2 complete; a repeated step counts once (but still uses rate-limit budget); saved progress expires after 180 days.
- Journeys: 2–10 configured stages × 1–10 nodes, set up in Creator Hub (*Analytics → Journeys → Create*); names ≤ 50 characters; progress only moves forward; pass a fresh session ID for each repeatable attempt; up to 3 custom fields.
- A global rate limit applies; the formula "120 + 20 × CCU per minute" circulates but isn't on these pages [VERIFY]. **Never log inside loops; aggregate.**

Template: `Services/Telemetry.luau` (deduplicated FTUE funnel, journeys, economy, cleanup).

## Feel tech: sound and haptics

[VERIFIED 2026-12-17 against D18, D19.]

- **Audio API graph:** `AudioPlayer` → `Wire` → effects (`AudioPitchShifter.Pitch`, `AudioCompressor`) → `Wire` → `AudioDeviceOutput`. Set the sound with **`AudioPlayer.Asset`**; `AssetId` is deprecated.
- **Haptics:** `HapticEffect` with `Type = Enum.HapticEffectType.Custom` and `SetWaveformKeys({FloatCurveKey…})`. **Key times are in milliseconds, values 0–1.** The docs' samples parent the effect to `Workspace` before `Play()`. Buttons have `GuiButton.PressHapticEffect` and `HoverHapticEffect`.
- Template: `Controllers/FeelController.luau` plays sound, pitch step, haptic and a UI punch on the client within the frame, before the server answers (ch. 06 latency budget).

## Mobile performance

A crash on a cheap phone in minute one counts as a bounce.

- **Budgets:** stay inside 16.7 ms per frame. Roblox's performance docs are the reference for draw calls and triangle counts (figures of < 1,000 draw calls and < 1M triangles are commonly cited [VERIFY]). On 2 GB phones, developers report only ~800 MB available to Roblox before an out-of-memory crash [VERIFY: developer testing].
- `StreamingEnabled` on any non-tiny map; avoid `ModelStreamingMode.Atomic` on huge models; set `PrimaryPart = HumanoidRootPart` on custom character models.
- Anchor static geometry; `CollisionFidelity` Box or Hull on decorative meshes; `CastShadow = false` on small or moving props; built-in materials over large custom textures; transparency 0 or 1, never stacked semi-transparent parts.
- Disconnect signals and clear references when things despawn, so long-running servers don't leak memory.
- Design UI in Studio's device emulator **and** test on a real low-end phone. Respect `ScreenGui.ScreenInsets`; touch targets ≥ 44×44 px; text ≥ 16 px at ≥ 4.5:1 contrast; key HUD away from the thumbsticks.
- Split UI into a few ScreenGuis by `DisplayOrder` and disable hidden ones; pool repeated elements (damage numbers, notifications); cancel a running tween before starting a new one on the same object; fixed `TextSize` with a parent `UIScale` instead of `TextScaled` everywhere.
- All tuning numbers (prices, timers, drop rates) in **one Config module** (`src/shared/Config.luau`), so balance patches take minutes.
- Studio Version History (or a git commit) before every big change.
