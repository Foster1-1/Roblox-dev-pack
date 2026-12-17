---
name: combat-systems
description: Design, implement, and review Roblox combat systems, including battlegrounds and ragdoll fighters. Use for melee, ranged, abilities, combos, directional block/parry, cooldowns, hit detection, knockback and ragdolls, damage validation, status effects, bots and enemy AI, combat UI, balance knobs, VFX/SFX, and exploit-resistant remotes.
---

# Roblox combat systems

## Goal

Combat that feels instant on the attacker's screen, fair on the defender's, and is decided by the server.

## Authority

- The client sends **intent**: the input, aim direction, the move used, a target candidate.
- The server validates range, cooldown, stamina/state (alive, not stunned), line of sight, team, and timing, then decides the hit, damage, knockback, kill credit and loot.
- The client never decides the final hit, damage, reward, kill credit or loot.
- Rate-limit every combat remote per player (`RemoteGuard` in the template).
- Balance tables live in one Config module, read by both sides; the server's copy is the one that counts.

## Feel without trusting the client

Players feel an action as theirs when it responds within ~100 ms; a server round trip blows that (playbook ch. 06).

- On input, the client plays the wind-up animation, the swing sound and a haptic **immediately** (`FeelController`).
- The hit *confirmation* (impact sound, damage number, hit-stop) plays when the server confirms. For a snappier feel, play a predicted impact on the client and correct quietly if the server rejects it.
- **Hit-stop** of 0.03–0.08 s on confirmed hits, screen shake scaled by damage, a distinct sound per outcome: hit, block, parry, crit, whiff.

## Hit detection

- **Server-side spatial queries** (`workspace:GetPartBoundsInBox`, `Blockcast`/`Spherecast`, or raycasts) at the server's view of the attacker's position and facing, over the move's active frames.
- **Lag tolerance:** accept a target the client claimed if it was within range at some point in the last ~100–200 ms (keep a short position history per character on the server). Reject anything outside that window.
- Melee range checks with a small tolerance; ranged attacks validate origin (near the character) and direction.

## Directional block / parry (mind-game combat)

A three-direction system (left/right/up, e.g. Q/E/F on PC, three big buttons on mobile):

- Each attack has a direction and a short telegraph (wind-up) that shows it.
- A matching block **parries** (attacker staggered); a wrong guess takes the hit. Parry window ~150–250 ms, tuned in Config and checked on the server with lag tolerance.
- **Input buffering:** queue the next input during the last ~100 ms of a move so combos feel responsive.
- Readability first: the telegraph must be visible at phone size and without sound.

## Knockback and ragdolls

- Ragdolls are the most clippable part of a brawler and the hardest to network.
- Apply knockback from the server (or the server-authoritative simulation), then give the ragdolled character's network ownership back to its player or let the server own it until recovery: pick one model and keep it consistent.
- **Server Authority** (2026 full release) handles simple single-assembly mechanisms best; ragdolls are multi-assembly. **Prototype ragdoll knockback under it in week 1** before committing (playbook ch. 08).
- Environmental kills (ring-outs, wall slams, breakable glass) are physics moments, cheaper than bespoke finisher animations.

## Avatars

- **R6 forfeits the US 18+ DevEx rate** (+42.1% on eligible spend). Use R15 Only, or a custom rig that meets the documented requirements (playbook ch. 02). Animation packs must be R15.

## Low player counts

Match-based PvP dies in empty lobbies at 20–150 CCU (playbook ch. 06):

- Small servers (6–8).
- **Bots** that fill to a minimum (e.g., 4) and fight believably: approach, telegraph, block sometimes, retreat at low health.
- A drop-in mode (free-for-all, waves) rather than queues.

## Combat loop design

- Anticipation → action → impact → recovery for every move.
- Clear cooldown and ability availability on the HUD.
- Strong feedback for hit, miss, crit, block, parry, dodge and death.
- Enemy tells and fair counterplay.
- Early encounters that teach through safe repetition (a bot on spawn that goes flying on the first tap).
- **Loss is recoverable:** losing a fight resets the round, not the player's progress. A kill-progression game that reset all gear on death drew players but sat at a ~46% like ratio (Dec 2026).
- Unlock moves by play, not by paid crates; sell cosmetic versions (fire punch, lightning kick). Random cosmetic crates follow the odds rules (`monetization-compliance`).

## Implementation areas

- Hitboxes and spatial queries; position history for lag tolerance.
- Cooldowns, stamina/energy.
- Damage types and modifiers.
- Status effects (stun, stagger, slow) with duration, stacking and cleanup.
- Bot and enemy AI: target selection, leash rules, difficulty scaling.
- Rewards tied to server-confirmed contribution (damage dealt, KOs, assists).
- Kill-cam / "finisher of the round" replay for clips (`CaptureService` prompts at peak moments; `launch-liveops`).

## Workflow

1. Locate combat scripts (`script_search`, `script_grep`, or `src/` under Rojo).
2. Read attack, damage, enemy and reward scripts.
3. Inspect remotes and combat instances (`search_game_tree`, `inspect_instance`).
4. Edit.
5. Playtest with `start_stop_play`, `user_keyboard_input`, `user_mouse_input`, `screen_capture`; test with two players in Studio's local server.
6. Check `get_console_output`.

## Output

- Combat state flow (per move: telegraph, active, recovery).
- Server validations per remote.
- Balance knobs (in Config).
- Feedback hooks (client-predicted vs server-confirmed).
- Exploit and regression tests (speed/reach/cooldown spoofing, spam).

## Next

Validate every combat remote and damage path with `security-economy`, add impact with `animation-audio-feedback`, and verify with `playtest-qa` and `mobile-playtest`.
