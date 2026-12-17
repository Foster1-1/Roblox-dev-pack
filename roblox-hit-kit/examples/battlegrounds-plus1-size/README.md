# Worked example: auditing and redesigning a battlegrounds pitch

**Date:** 17 Dec 2026. **Skills used:** `idea-finder` (method), then `combat-systems`, `monetization-compliance` and `launch-liveops` for the build notes. Every market number below is a **[SNAPSHOT]**: re-run the research before acting on it.

## The input

A 16+ battlegrounds game ("battlegrounds because it's 16+").

**Original pitch:**

- Directional combat: attack and block left (Q), right (E) and up (F).
- A combat deck: pick your moves (heavy punches, light kicks, staggers); moves chain in a 3-move cycle until you switch direction.
- Environmental kills: throw people into walls and objects, break things, with a finisher animation per object.
- Mirror's-Edge parkour: wall runs, springboards, flips, scramble-ups, slides.
- R6 avatars; crates that unlock new moves.

**Improved v1 (2–3 week target):** ragdoll as the star (landed hits send people flying; wall slams as physics, not animations); the Q/E/F mind game (a matching block parries, a wrong guess takes the hit); a 4-slot deck (one move per direction + a special) with moves dropping from rarity crates; one dense arena (rooftop/kitchen/warehouse) with slide, vault, wall jump; drop-in free-for-all, a kill-streak bounty, a "finisher of the round" replay.

## Step 1–2 · Market snapshot and waves

| Signal | Data (17 Dec 2026) | Source |
|---|---|---|
| Ragdoll physics sandboxes wave | 80.4k players across 9 games, **down 8.7k** this week, two fewer games than before | Clone-wave tracker [R33] |
| Minecraft-style PvP arenas wave (includes kill-progression games) | 43.3k players, **up 25.2k** this week | Clone-wave tracker [R33] |
| Roblox search "ragdoll fight" | 31 fighting games: **11 above 4k**, 8 at 1–4k, 12 under 1k | Roblox search |
| Roblox search "bar fight" (and club, office, bistro brawls) | **0–235** players each | Roblox search |

## Step 3–4 · Lifecycle and winners vs losers

| Game | Launched | What it changed | Result |
|---|---|---|---|
| Half Punch | 26 Oct | Half-Sword-style physics fighting; up to 7 players per server | **36.6k** playing, 92.6% rating |
| Ragdoll MMA Club | 18 Nov | **Head/body guard (guess wrong, take the full hit)** + career, ranked, gym, crates | Peaked at **20k** in December |
| Ragdoll Wars | 17 Oct | Ragdoll combat with NPC fighters | 92–93% rating |
| For Glory | 25 Nov | Ragdoll gladiator arena | Charting |
| Ragdoll Prison | 2 Dec | Single-player prison setting | ~58% rating |
| +1 Upgrade Per Kill | — | Each kill upgrades gear one tier; **death resets everything** | Played, but a **46%** like rating |
| fight in a town | 2022 | Free-for-all + parkour in a town | Older, steady |
| Bar / club / office / bistro brawls | — | **Setting only** | 0–235 players |

**Diagnosis:**

- **Change the verb, not the noun.** Winners changed how fighting or progression works. Brawlers that only changed the setting are dead (playbook ch. 04).
- **The pitch's main twist is taken.** Ragdoll MMA Club already ships the "guess the guard or take the full hit" mind game, plus career, ranked and crates.
- **The wave is ~2 months old and the sandbox half is cooling,** while the kill-progression PvP wave next to it is rising.
- **Punitive loss costs likes:** a full reset on death drags +1 Upgrade Per Kill to 46% (playbook ch. 05).

## Step 5 · Reference-class odds

11 of 31 visible ragdoll fighters above 4k (~35%) is an **upper bound**: search hides dead games, and the winners launched earlier into a less crowded wave. Entering mid-wave against games rated 90%+, discount heavily.

## Step 6 · The intersection

Two validated clusters overlap: **ragdoll fighting** (proven, crowded, cooling at the sandbox end) × **kill progression** (rising fast, but its leading game frustrates players with resets). No Roblox ragdoll brawler built around growing per KO turned up in searches on 17 Dec. **Re-check, sorted by newest, on the day you start.**

## Step 7 · Audit and scores

| | Original pitch | Improved v1 | **+1 Size Per KO** |
|---|---|---|---|
| One-sentence fantasy | 2 | 3 | 5 |
| Thumbnail-ability | 3 | 4 | 5 |
| 10-second fun | 2 | 4 | 5 |
| Proven loop | 3 | 4 | 4 |
| Real twist | 3 | 2 (taken) | 4 |
| Return hooks | 3 | 3 | 3 |
| Co-play | 3 | 3 | 3 |
| Monetization surface | 2 | 3 | 3 |
| **Total / 40** | **21** | **26** | **32** |

**What kills the original:** four big systems at once (scope trap); dozens of custom R6 animations that are hard to make look non-generic; directional blocking that needs clean hit registration under lag; deep-skill fighting that discovers worse than a simple hook; **R6 forfeits the US 18+ DevEx rate** (0.0054 vs 0.0038 per Earned Robux), which matters most for exactly the 16+ audience it targets; **moves from crates** are pay-to-win and fall under the paid-random-item rules.

## Step 8 · The redesign on one page

**+1 Size Per KO** (working title). *A ragdoll brawl on a rooftop where every knockout makes you bigger, and the biggest player becomes everyone's target.*

- **First 10 seconds:** spawn facing a bot at the roof edge; one tap sends it flying off the building. Always the same, always good.
- **Core loop:** KO → +1 size → heavier hits that launch people farther, but slower and an easier target → knock out the giant → bounty coins → spend on cosmetics and levels.
- **The skill layer (kept from the pitch):** the Q/E/F direction mind game, as three big buttons on mobile. A matching block parries and staggers; a wrong guess takes the hit. Learn it in 10 seconds, master it over hours.
- **Environmental moments (kept):** ring-outs off the edges, wall slams, breakable glass. Physics moments, not bespoke finisher animations.
- **Kept:** the "finisher of the round" replay (ready-made clips; prompt `CaptureService` sharing on it).
- **Cut:** moves from crates. Moves unlock free by level; crates hold cosmetic effects and emotes only, with odds shown and `PolicyService` honored. Full parkour waits for a later update; v1 has slide, vault, wall jump.
- **Death:** size resets, coins and XP stay. Losses are recoverable and social (you know who dropped you), never punitive.
- **Low player counts:** 8-player servers, bots fill to 4, drop-in free-for-all (no queues).
- **Return hooks:** 3 daily challenges from a pool of 10; a weekly "biggest ever" leaderboard; a new rooftop every 2 weeks; a resume card ("Size 14 record: beat it").
- **Money:** a starter pack after the first KO; cosmetic finishers, trails, taunts; VIP; private servers for squads. Nothing that raises stats.
- **Avatars:** R15 Only.
- **Thumbnail:** a tiny fighter mid-leap toward a giant teetering at the roof edge, the giant looking down at him (gaze cue), city drop behind. Show the moment *before* contact: broad-audience thumbnail rules bar violent contact.

## Build notes (from the other skills)

- **Week 1 risk spike:** ragdoll knockback under Server Authority. It handles simple single-assembly mechanisms best and ragdolls are multi-assembly, so prove it (or choose a network-ownership model) before anything else (`combat-systems`).
- **Feel:** wind-up, swing sound and haptic on the client in the same frame (`FeelController`); impact, hit-stop and size change on server confirmation.
- **Parry window:** 150–250 ms, server-checked with a short position/timing history for lag tolerance.
- **Onboarding funnel:** Joined → SawHook (bot visible) → FirstAction (first hit) → FirstReward (first KO) → FirstVisibleUpgrade (first size-up) → StartedLoopTwo (`analytics-telemetry`).

## Risks

- **Timing:** the wave is ~2 months old and the sandbox half is cooling. Ship by late January. 2–3 weeks is optimistic; 3–5 is realistic, because directional blocking that feels fair under lag is the hard part.
- **Someone ships "+1 per KO" first.** Search Roblox (newest first) the day you start and before launch.
- **Discovery for skill fighters** is weaker than for simple hooks; the size twist and the replay clips are what carry the click.
- **The pivot rule** (playbook ch. 11): zero Home recommendations after 1–2 weeks of small ads → kill and take the next shot.

## Step 9 · Odds

About **15–25%** to reach ~1k+ steady CCU, and **under 5%** for 10k+. Lower than the December ski-patrol case study (`skills/idea-finder/references/case-study-dec-2026.md`), because this enters mid-wave against games rated 90%+.

## Sources

- Clone-wave tracker: https://xyzinnyan.github.io/roblox-clone-waves/ (read in a browser, 17 Dec 2026)
- Roblox search "ragdoll fight": https://www.roblox.com/discover/?Keyword=ragdoll%20fight
- Roblox search "bar fight": https://www.roblox.com/discover/?Keyword=bar%20fight
- Ragdoll MMA Club history: https://rowatcher.com/games/10777522599/ragdoll-mma-club
- US 18+ DevEx rate and avatar rules: https://create.roblox.com/docs/production/monetization/18-plus-devex-rate
- Thumbnail content rules: https://create.roblox.com/docs/production/publishing/thumbnails
