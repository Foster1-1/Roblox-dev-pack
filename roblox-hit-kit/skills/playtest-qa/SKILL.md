---
name: playtest-qa
description: Playtest Roblox experiences through Studio MCP with attention to first-session fun, mobile UX, console errors, progression, saves, purchases, social hooks, performance, and exploit-sensitive flows.
---

# Roblox playtest QA

## Purpose

Verify that a change works in Studio and supports player-facing quality. A playtest proves both behavior and feel.

## Setup

1. `list_roblox_studios`; if several are open, confirm which place you're testing.
2. `get_studio_state`.
3. `start_stop_play` when verification needs live behavior. For anything with two players (trades, PvP, co-op), use Studio's local multi-client server.

## Checklist

**First session** (spec in playbook ch. 06):

- The thumbnail's fantasy is visible at spawn; first action within 5–15 s; first reward by ~45 s; a visible transformation by ~2 min.
- No pop-ups, menus or shop prompts before the first win.
- The next objective is visible after each loop.

**Systems:**

- Controls work without keyboard-only assumptions.
- HUD text readable and not blocking gameplay.
- Rewards, currency, XP and progress update correctly, and only from the server.
- Saves survive leave → rejoin; receipts can't grant twice (`datastore-persistence`).
- Remotes reject wrong types, `NaN`, spam and other players' items (`security-economy`).
- Monetization prompts are optional and don't interrupt the first session; odds are shown on anything random.
- Social features (invite, friend bonus) visible early where relevant.

**Health:**

- No obvious frame drops or runaway instance/script growth.
- `get_console_output` has no new errors or warnings.

## Tools

- `character_navigation` for movement and route checks.
- `user_keyboard_input` and `user_mouse_input` for controls and UI.
- `screen_capture` for visual verification.
- `get_console_output` for errors.
- `inspect_instance` or `execute_luau` for state checks after interaction.

## Report format

- What was tested.
- Evidence (screenshots, console results, timings).
- Pass/fail by area.
- Bugs or risks ranked by player impact.
- The recommended next verification step.

Don't mark roadmap items complete without the owner's approval, even after a passing playtest.

## Next

Send bugs to `debugging-bugfix` and performance issues to `performance-optimization`. If the slice passes, record it in `studio/ledger.md` (`brick-by-brick`) or the project's roadmap. Before a public launch, run the `launch-liveops` checklist.
