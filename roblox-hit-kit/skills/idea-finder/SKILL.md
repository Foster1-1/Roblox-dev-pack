---
name: idea-finder
description: Find, validate and design Roblox game ideas with the best evidence behind them, using live chart research, clone-wave analysis, reference-class hit rates and the Roblox Hit Playbook. Use when asked for a Roblox game idea, to judge or redesign one, or to plan a Roblox launch.
---

# Roblox idea finder

Turns "give me a Roblox game idea that can win" into a researched, evidence-backed answer. Two parts:

1. **The hunting method** (this file): research the live Roblox market and pick the idea with the most evidence behind it.
2. **The playbook** (`../../playbook/` from this skill's folder, i.e. the plugin root's `playbook/`): how Roblox ranks games and how to build, package, launch and run one. Read only the chapters you need.

Supporting files:

- `references/data-sources.md`: the sites for live research, URL patterns that work, and their quirks.
- `references/field-notes.md`: condensed notes from the 17 developer videos the playbook cites as [S1]–[S17] (source list in `../../SOURCES.md`).
- `references/case-study-dec-2026.md`: a full worked example (4 Dec 2026). The model for a finished answer.
- `../../examples/battlegrounds-plus1-size/`: a second worked example (17 Dec 2026): auditing and redesigning a pitch.

## Non-negotiable rules

1. **Research live every time.** Charts change weekly. Every number in the reference files is a dated snapshot, useful only as an example or a baseline. Never present it as current.
2. **Never promise high win rates.** No idea has an 80% chance. Give honest reference-class odds (step 5) as two ranges: reaching ~1k+ steady CCU, and reaching 10k+.
3. **Judge the idea, not the execution,** when asked for that, but still flag execution-heavy risks (soft-body physics, netcode feel, animation volume).
4. **Mass market by default.** When the user asks for ideas "for the people", optimize for the widest Roblox audience, not their personal taste. Use their interests only when they ask.
5. **Proven loop + real twist.** Not an original genre nobody searches for, not a near-copy (Roblox deprioritizes near-identical metadata and place files). **Change the verb, not the noun** (playbook ch. 04).
6. **Stay inside policy** (playbook ch. 02, 09, 13): no reward-for-watching feeds (they bar a game from Kids & Select); odds shown on paid random items; no random rewards for ads; no pay-to-win; no real brands or IP.
7. **Check the money path:** R6 avatars forfeit the US 18+ DevEx rate; a kids' theme needs a plan to clear 100 highly engaged players (ch. 02).
8. **Cite sources** for every live number in the answer.

## The hunting method

Work through the steps in order. Fire independent searches and fetches in parallel.

### Step 1 · Snapshot the market (today's data)

From `references/data-sources.md`, collect:

- **Most played now** (top 20–50): what holds players.
- **Top Trending + Up-and-Coming:** what Roblox is pushing.
- **Fastest growing:** 24 h breakouts and 7-day risers with age in days.
- **New games on the charts** (created in the last 60 days).
- **Clone waves:** games grouped by shared idea, with game count, players, growth and estimated earnings (browser only; JS-rendered).

For each interesting game note: name, age (days), genre, CCU now, growth, chart positions.

### Step 2 · Cluster into waves

- **Clone waves** (same title or gameplay: "Throw/Snipe/Cast ___ for Animals", "Realistic Ragdoll ___", "Steal a ___"): entries cannibalize each other.
- **Genre waves** (same fantasy, distinct entries: rescue-job sims): each entry is a different job, so they compete less. **Usually better odds for a newcomer.**

For each wave note: number of games, total players, growth direction, the first mover's launch date, and whether new entries still break out.

### Step 3 · Place each wave on its lifecycle

Phases (playbook ch. 04): first to market → template flood → only mutations survive.

For the first mover, look up launch date, breakout date and all-time peak (per-game history sites in `data-sources.md`). Compare the **wave's age plus your time to ship** (2–3 weeks for an AI-assisted MVP of a simple loop; 3–5 for combat or physics) with how long similar waves lasted. If the wave will be past its peak when you ship, you need a strong mutation or a different wave.

Seasons are waves too: name the holiday or season window and its end date.

### Step 4 · Diagnose winners vs losers inside the wave

Search Roblox for the wave's keyword (browser; sort by relevance, then newest) and list the copies with player counts. Ask what the winners kept and what the losers changed.

Dec 2026, "___ for Animals":

- **Winners** kept the core skill (aim/launch for distance → catch a collectible that earns $/sec) and swapped in a **new verb**: Snipe 120k+, Fish for Secret Animals 14k, Shoot Arrows 8.6k, Cast 7k+.
- **Losers** kept the verb and swapped the noun (Throw Food for Dragons 265, Throw Meat for Dinosaurs 490), or picked a verb with no aim skill (Backflip 635, Swim 80, Run 0).
- Pure reskins spike and die (Throw Food for Clowns: 18k peak → ~800).

This diagnosis tells you what kind of twist the market rewards.

### Step 5 · Reference-class odds

From step 4, count copies by tier: ≥ 4k CCU, 1–4k, < 1k.

- The visible ratio is an **upper bound**: search shows games with traction and hides dead ones.
- Compare classes; pick the one with the best ratio **and** room left (few entrants, still growing).

### Step 6 · Find the intersection

The highest-evidence ideas usually sit where **two validated demand clusters overlap**, inside an **open season window**, with **no direct Roblox competitor**.

Check that no competitor exists: web search for the concept + "roblox"; Roblox search **sorted by newest** (a check once missed a game created two days earlier); off-platform versions (Steam, mobile), which are a demand signal, not a reason to drop the idea.

Generate 3–6 candidates this way, then narrow down.

### Step 7 · Score each candidate

Playbook ch. 04:

- **Five traits** of a viral idea; **four boxes** every winner ticks.
- **The 8-criterion scorecard, 0–5 each. Don't build below 28/40.**
- **Gates:** audience (Kids & Select, or deliberately 16+/18+; avatar plan vs the 18+ rate), scope (MVP in ≤ 3 weekends, ≤ 5 weeks for heavier genres), timing (on the way up), low-CCU survival (bots, small servers, or PvE).

### Step 8 · Design the winner on one page

- **Title** in the dominant style of its wave ("Verb a Noun", "X Sim", "+1 X Per Y").
- **One-sentence pitch.**
- **First 10 seconds:** the thumbnail's promise, playable immediately (ch. 06 spec).
- **Core loop:** "do X → get Y → unlock Z".
- **Variable rewards:** random events, rarities, rare spawns.
- **Co-play:** why it's better with a friend.
- **Return hooks** for D1, D2–7 and D8–28 (resume card, offline progress, weekly content).
- **Losses:** recoverable and social, never punitive (ch. 05).
- **Monetization:** starter pack after the first win, cheap consumables, cool passes, no pay-to-win, odds shown (ch. 09).
- **Thumbnail concept** that respects broad-audience content limits (ch. 10).
- **Risks** and the **ship-by date**, plus the pivot after the season or wave.

### Step 9 · Honest odds and next steps

- Reference-class ranges for ~1k+ steady CCU and for 10k+.
- Recommend **2 parallel MVPs** when possible, and let the pivot rule (ch. 11) decide.
- Point to the launch checklist and ad budgets (ch. 11).

## Answer formats

The user often reads on a phone. About 2 screenfuls.

**One idea:**

1. One line of honest framing (no "80%" promises).
2. **The idea:** bold name + one-sentence pitch.
3. **Why the data picks it:** 3–5 bullets with cited live numbers.
4. **The game:** first 10 seconds, core loop, random rewards, co-play, return hooks, monetization.
5. **Risks:** deadline, the hard technical part, the seasonal pivot.
6. **Odds:** reference-class ranges.

**A list of mass-market ideas:** 4–6 entries, each with a "Verb a Noun" title, a /40 score, pitch, loop + twist, first 10 seconds, hooks, monetization and one risk. Shared baseline: original IP, art readable by ages 7–40, one-button mobile controls, odds shown, no feed rewards. End with: "search Roblox first: if 3 copies blew up this week you're late; if one is growing at ~200 CCU you're early."

**Auditing someone's idea or pitch:**

- **What's strong:** loop proof, mutation quality, audience fit.
- **What will kill it:** scope trap (several big systems at once), empty-lobby risk for match-based PvP, a twist a competitor already has, references that don't travel, R6 vs the 18+ rate, random items that sell power.
- **Scores** for the original and the redesign.
- **The cut-down version** that ships in 3 weekends, plus the one twist that makes it new.

## When the user wants a launch plan or the full guide

Read the playbook and adapt it: ch. 03 (algorithm and targets), ch. 09 (monetization), ch. 10 (packaging), ch. 11 (launch, pivot rule), ch. 12 (live ops), sized to the user's available hours.
