---
name: game-ux
description: Design and critique Roblox game UX, HUDs, menus, onboarding, mobile controls, and progression surfaces. Use when making a Roblox experience feel clear, fast, touch-friendly, and retention-aware, or when writing a UI design brief before building.
---

# Roblox game UX

The first-session spec (second by second, 0–180 s) is in playbook ch. 06 (`../../playbook/06-first-session.md`). This skill applies it to screens.

## UX principles

- The player is doing the thumbnail's fantasy within 5–15 seconds. No menus, splash screens, update logs or shop pop-ups before that.
- Teach by doing: one active cue at a time, placed **in the world** (glow, beam, arrow) rather than in a text panel. Remove a hint once the player has done the thing twice.
- Working memory holds 3–5 things: at most four HUD elements while playing.
- Rewards loud enough to understand, short enough to keep momentum. The first reward visibly changes the world or the avatar.
- Design for phone screens first, then tablet and desktop.

## Mobile-first controls

- Large touch targets (≥ 44×44 px) and generous spacing.
- Avoid precision dragging unless the game is built around it.
- Add auto-targeting, aim assist, snapping or simplified actions where useful.
- Keep critical buttons away from screen edges, system gesture zones and the thumbsticks; respect `ScreenInsets`.
- Text ≥ 16 px at ≥ 4.5:1 contrast; nothing important under the thumbs.

## HUD and menus

- Surface the current objective, currency, progress, health/energy and the next reward.
- Keep deep menus optional during the first session; no menu inside a menu.
- Consistent iconography and button placement; drawn icons, never emoji.
- Progress bars and collection meters visible during the loop.
- No pop-ups interrupting the core action, especially in the first five minutes.
- The starter pack appears once, after the first win, never before.
- On rejoin, a one-tap **resume card** ("2/3 done · Resume") instead of a daily-reward calendar.

## Onboarding flow

1. Spawn facing the first interactable or objective, already in motion.
2. Prompt one action, in the world.
3. Give immediate feedback (client-side, within ~2 frames) and a reward.
4. Show the next short goal.
5. Reveal social, shop and progression context only after the player has acted.

## UX review output

- First-action time (seconds), measured.
- Friction points before gameplay.
- Mobile-control risks.
- Missing progression signals.
- Social visibility gaps.
- Monetization interruptions.
- Priority fixes ranked by their effect on the bounce and play-day signals.

## Design the UI before it is built

For any non-trivial surface, produce and get approval on a **UI design brief** before `ui-implementation` builds it. It is the visual contract and stops improvised layouts, states and mobile behavior mid-build. Roblox UI is built in Studio, so the brief is Markdown (with reference images or screenshots), not an HTML mockup.

Write it to `design/features/<feature-slug>/design.md`; global patterns (palette, type scale, spacing, components) live in `design/DESIGN.md`. The brief covers:

- The player's goal and which surface or flow this is (HUD, shop, reward, menu…).
- Layout and responsive behavior on **mobile, tablet and desktop**, including safe areas and thumb zones.
- Every state: **default, empty, loading, error, and locked/permission**.
- Interactions and copy rules.
- A `Status:` line: `draft` until the user approves, then `approved`.

Iterate until the user approves, then set `Status: approved`.

## Next

Hand the approved brief to `ui-implementation`. Verify the built result with `mobile-playtest` and `playtest-qa`.
