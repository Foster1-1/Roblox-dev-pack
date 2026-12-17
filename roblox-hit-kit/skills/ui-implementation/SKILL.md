---
name: ui-implementation
description: Implement Roblox UI in Studio. Use for ScreenGui, HUDs, menus, mobile-safe layouts, UI state controllers, touch controls, buttons, progress bars, shop panels, reward surfaces, button haptics, and verifying UI through Roblox Studio MCP.
---

# Roblox UI implementation

## Goal

UI that is readable, responsive, touch-friendly, cheap to render, and connected to real game state without trusting the client for valuable decisions.

## Design gate (read before building)

Don't improvise UI. Before building a non-trivial surface, read its approved brief:

- `design/DESIGN.md`: global palette, type scale, spacing and patterns.
- `design/features/<feature-slug>/design.md`: this surface's layout, states and mobile/tablet/desktop behavior. It must say `Status: approved`.

If the brief is missing or still `draft`, stop and run `game-ux` to produce it (or get an explicit user override). Build every state it specifies (default, empty, loading, error, locked), not just the happy path.

## Architecture

- UI construction and state updates in client-side controllers (Fusion or Vide for reactive UI; avoid legacy Roact).
- Reward, purchase, inventory and currency decisions on the server; remotes request actions, never grant value.
- Shared UI constants and formatting helpers in `ReplicatedStorage`.
- Separate HUD state, menu state, notification state and input handling as the UI grows.
- Prices are read at runtime (`GetProductInfoAsync`, regional price levels), never hard-coded in text (`monetization-compliance`).

## Layout rules

- Phone-first. `UIScale`, constraints and anchors used deliberately; respect `ScreenGui.ScreenInsets`.
- Important buttons away from corners, system gesture zones and thumbsticks.
- Tap targets ≥ 44×44 px with clear pressed / disabled / loading states.
- No text overflow in small buttons or compact panels; fixed `TextSize` with a parent `UIScale` instead of `TextScaled` everywhere.
- Core HUD visible without blocking the playfield; at most four elements while playing.

## Performance rules

- Split UI into a few ScreenGuis by `DisplayOrder`; set `Enabled = false` on hidden ones.
- Pool repeated elements (damage numbers, notifications).
- Cancel a running tween before starting another on the same object.
- No per-frame layout work.

## Feel

- Press: shrink to ~0.92 in 0.06 s and spring back; numbers count up, never jump; panels arrive from where they were tapped in ~0.2 s (`brick-by-brick/references/feel.md`).
- Button haptics: `GuiButton.PressHapticEffect` / `HoverHapticEffect` with a `HapticEffect` (`FeelController.BindButtonHaptics` in the template).

## Common surfaces

- HUD: objective, currency, health/energy, progress, next reward.
- Upgrade panel: current value, next value, cost, affordability.
- Shop: optional offers, clear benefit, odds visible on anything random, no first-session pressure.
- Rewards: short celebration, visible delta, next goal.
- Resume card on rejoin.
- Settings: audio, graphics, vibration, text size, camera shake off.

## Workflow

1. Locate UI scripts and GUI instances (`script_search`, `script_grep`, `search_game_tree`, or `src/client` under Rojo).
2. Read scripts and inspect GUI instances.
3. Edit code, or use `execute_luau` for targeted GUI construction in Edit mode.
4. Verify with `start_stop_play`, `user_mouse_input`, `user_keyboard_input` and `screen_capture`.
5. Check `get_console_output`.

## Verification

- Text fits on phone-sized screens.
- Buttons have obvious affordances and states.
- The UI doesn't block the first action.
- Valuable actions are server-validated.
- The surface matches the approved brief on mobile, tablet and desktop, including empty/loading/error states.
- No new console errors. `slop_check.luau` reports no emoji icons, default fonts, bare rectangle buttons or sub-44 px buttons.

## Next

Verify with `mobile-playtest` and `playtest-qa`. If the UI added server actions, review the trust boundary with `security-economy`.
