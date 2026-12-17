# 12 · Live ops and diagnostics

Launch only switches the sensors on. From a game running at ~21k CCU and ~$131k/month [S14], plus the anti-habituation rules from ch. 05.

## Patches and updates

- **Patches** (daily, silent): bugs, exploits, same-day anti-cheat fixes, balance, monetization tweaks.
- **Updates** (weekly → bi-weekly): each aimed at a **specific Home-recommendation signal** plus player feedback. Ship the first update fast after launch.

## Four data sources

1. **Qualitative:** Discord bug and suggestion channels (hardcore players), the group wall (younger, casual players), the Feedback tab's AI summary.
2. **Quantitative:** the Home Recommendations signals (last 7 days), the onboarding funnel, journeys, economy events (ch. 08).
3. **Competitors:** play what your players also play; find what they have that you don't. You're graded against them (ch. 03).
4. **Polls:** test appetite, but don't hand out everything players ask for (giving everyone the rarest item wrecks the economy).

## People

- **Core playtesters:** 8–10 committed players in a private Discord forum; plan and test every update with them. Players aren't designers, so filter.
- Check which **Discord server tags** your core players wear: that's what else your audience plays. Ask which old games they loved (one studio found a 2018 game with 92M visits this way) [S14].
- **Split roles:** a producer (data, community, roadmap) and developers (execution). Keep live ops in-house; outside buyers tend to milk pay-to-win and abandon the game [S14].

## Weekly cadence [S14]

```
Sat      launch the update/event → plan the next one the same day
Sun      assign tasks
Mon–Wed  build + review
Thu      feature-complete
Fri      internal + core playtest
Sat      launch (with a scheduled live event)
```

## Anti-habituation rules

The median game that reaches 1M CCU loses ~91% of its best month within a year or so (ch. 07). Three rules for every update:

1. **Cap economic inflation.** No unbounded giveaways, and fix duplication the day it appears. When the expected reward keeps rising, normal play starts to feel like a loss. Watch economy events: sources should not outrun sinks week over week.
2. **Keep live events bounded.** Scheduled events (Saturday chaos, a "director" override an hour before a patch) should change cosmetics, variants and the mood, not break progression permanently.
3. **Rotate the kind of novelty,** not the size of numbers: alternate mechanical mutators, co-op modes, lore chapters (mysteries), and prestige tiers that reset the short loop while keeping long-term identity.

**Don't** [S14]: put monetization before gameplay · ship untested last-minute updates · try to please everyone · ship filler updates that target no signal (one skin is not an update) · get complacent after the first big month.

## The runbook: symptom → cause → fix

| Symptom (Creator Hub) | Likely cause | Fix |
|---|---|---|
| **Low PTR (< 2%), impressions stalled** | Weak contrast or crowding at phone size; the player-count badge covers key art; unclear title | Grid test (100 → 10), one high-contrast focal face looking at the threat, no micro-text; keep 2–5 thumbnails in personalization; add a gameplay video |
| **Stuck behind the 16+ gate, high ad bounce** | Kid-themed game advertised to 16+ players | Stop kid-themed ads; retune for 16+/18+, or clear 100 highly engaged players first (ch. 02) |
| **High PTR, high < 60 s bounce** | Thumbnail mismatch, pre-play UI, slow spawn, mobile crashes, delayed feedback | Check crash logs and the funnel's first steps; strip pre-play UI; show the fantasy in 5 s; first action by 15 s; client-side feedback within 2 frames; cap memory on a cheap phone |
| **Clean < 60 s, high 61–180 s bounce** | Dead walking, an invisible reward (just a number), awkward touch controls, an early paywall | Ghost-playtest; read the journeys; cut walking; make the first upgrade cheap and visible; hints after 10–15 s idle; starter pack only after the first win |
| **Short sessions (< 10 min) despite a clean start** | Flat difficulty (boredom) or overload (confusion) | 30–90 s tension → relief cycles; scale difficulty; give 2–3 real choices (route, build, class) |
| **Strong D1 (≥ 13%), collapsing D2–7 (< 2%)** | No return habit: no offline progress, no resume cue, punitive streaks, content done in one session | Resume card on join; offline timers and restocks; a streak grace day; rotating mid-week challenges |
| **Strong D7, collapsing D8–28** | Tolerance: nothing new; a solo-only loop; no mystery | Weekly mutators, persistent customizable bases, co-op multipliers, lore arcs, bounded live events, prestige |
| **Good retention, low revenue (< 2 R$ per DAU)** | Shop friction, narrow price ladder, regional pricing off | Starter pack after the first win; gateway pass; consumables; a subscription; rewarded video; price tests; `PromptAgeCheck` for the 18+ rate |
| **Like ratio falling below ~75–80%** | Pay-to-win, unpatched exploits, a broken mobile layout, dark patterns | Read the Feedback summary; silent same-day fixes; keep top rewards earnable for free; post update notes; audit against ch. 13 |
