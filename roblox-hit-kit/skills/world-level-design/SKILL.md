---
name: world-level-design
description: Design Roblox worlds, levels, hubs, zones, biomes, obbies, arenas, and exploration spaces. Use for spatial layout, landmarks, player flow, spawn design, objective placement, onboarding paths, traversal, sightlines, social spaces, performance-aware world layout, and guiding players without text.
---

# Roblox world and level design

## Goal

Build spaces that guide players naturally, support the core loop, and feel good on mobile.

## Spatial Flow

Design for:

- Spawn facing the live fantasy (the threat, the objective, the opponent) already in motion: the thumbnail's promise is visible at second 0.
- First action reachable within 5–15 seconds; no dead walking in the first minute (playbook ch. 06).
- Clear routes using shape, color, lighting, motion, and landmarks.
- Short loops that bring players back to rewards, upgrades, or social areas.
- New zones that visibly tease future goals.
- Safe space before challenge space.

## Landmarks And Readability

- Give each zone a readable silhouette and color identity.
- Use tall or distinct landmarks to orient players.
- Keep important interactables visually louder than decoration.
- Avoid clutter that hides objectives or enemies.
- Squint test: from spawn, the eye lands on the hero object, then the action, then the long-term goal, in that order.
- Make paths understandable without walls of text.

## Gameplay Placement

Place:

- Objectives where players naturally look and move.
- Rewards immediately after effort.
- Shops and upgrades near loop return points.
- Social spaces where players can show progress, and persistent spaces players own (a base, a booth) that are never destroyed.
- Bosses or challenges after preparation cues.
- Hidden secrets off the main path, not on the onboarding path.

## Performance-Aware Layout

- `StreamingEnabled` on any non-tiny map; stage distant content.
- Avoid over-dense prop clusters in the first playable area.
- Keep expensive particles, transparency, physics, and lights intentional.
- Use occlusion, terrain shape, and zone gates to control visual complexity.

## MCP Workflow

1. Inspect the world with `search_game_tree`, `inspect_instance`, and `screen_capture`.
2. Use `character_navigation` during Play mode to test routes and first-action time.
3. Use `execute_luau` for measurements, markers, or layout adjustments.
4. Playtest after layout changes and check `get_console_output`.

## Output

Return:

- Player path.
- Landmarks and guidance cues.
- Objective and reward placement.
- Social space plan.
- Mobile and performance risks.
- Playtest checks.

## Next

Check the layout's cost with `performance-optimization`, and confirm player flow and first-action clarity with `game-ux` and `playtest-qa`.