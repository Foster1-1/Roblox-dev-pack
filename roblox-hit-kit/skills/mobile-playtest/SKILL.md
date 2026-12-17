---
name: mobile-playtest
description: Playtest and QA Roblox experiences for phones and tablets. Use for device emulator checks, touch controls, safe areas, thumb zones, text readability, orientation, HUD overlap, first-action friction, haptics, and mobile performance verification through Studio MCP.
---

# Roblox mobile playtest

## Goal

Verify that the game works and feels good for phone-first players. Most of Roblox plays on mobile or mobile + PC, and a crash or confusion in minute one is a bounce.

## Device emulation

Studio's Device Emulator switches the viewport to phone and tablet sizes and orientations. If no tool in the session can switch the emulated device, ask the owner to switch it (or to test on their phone) and tell you which device, then continue with captures. Emulation is not a performance test: anything that might crash or stutter needs a real low-end phone.

## Workflow

1. `get_studio_state` to confirm the state.
2. Start play mode with `start_stop_play`.
3. Use the emulated phone and tablet form factors where available.
4. Exercise controls with `user_mouse_input`, `user_keyboard_input` and `character_navigation`.
5. Capture evidence with `screen_capture`.
6. Check `get_console_output`.

## Mobile checks

- The thumbnail's fantasy is visible at spawn; the first core action is reachable in **5–15 seconds** (measure it).
- Tap targets ≥ 44×44 px and spaced apart.
- Important buttons clear of thumbsticks, notches and system gesture zones (`ScreenInsets` respected).
- The HUD doesn't block movement, combat, collection or objectives; at most four elements while playing.
- Text ≥ 16 px and readable at arm's length on phone and tablet.
- Objective markers and reward feedback visible without opening menus.
- No keyboard-only requirement for core play; every PC key has a touch equivalent.
- Haptics fire on key actions and can be turned off.
- Menus scroll cleanly and never hide primary actions.
- On a real low-end phone: loads fast, no crash in 20 minutes, smooth in the first area.

## Report format

- Devices or emulated form factors checked.
- Time to first action (seconds).
- Control and HUD issues.
- Readability issues.
- Console, memory or performance risks.
- Highest-impact fixes before launch.

## Next

Run the full first-session pass with `playtest-qa`, and send any defect to `debugging-bugfix`.
