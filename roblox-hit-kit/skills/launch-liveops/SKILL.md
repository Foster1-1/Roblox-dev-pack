---
name: launch-liveops
description: Package, launch and run a Roblox game. Use for titles, icons, thumbnails and gameplay videos, the pre-launch checklist, ad budgets, clips and Share Links, the daily fixing phase, the kill/update/scale pivot rule, weekly update cadence, live events, anti-habituation rules, and diagnosing falling metrics after launch.
---

# Roblox launch and live ops

## Goal

Get a finished slice tested by the algorithm cheaply, read the verdict honestly, then either kill it fast or run it like a live service.

Source: playbook ch. 10 (packaging), ch. 11 (launch), ch. 12 (live ops and the runbook), all at `../../playbook/`.

## 1. Packaging (before launch)

- **Title:** says what you do ("Verb a Noun", "+1 X Per Y", "X But Y"); a kid gets it in one second; no giveaway bait.
- **Thumbnails** (rules checked Dec 2026): 16:9, 1920×1080; up to 10 images/videos on the page; **2–5 active for personalization** (Roblox measured +8.5% qualified play-through on average, up to +50%); nothing essential at the bottom (player-count overlay). Broad-audience limits: no violent contact, pointed firearms or crosshairs, heavy blood, horror faces, gambling imagery. Show the wind-up or the reaction, not the impact.
- **Make 100+ candidates, keep 10, grid-test** them at phone size beside today's top games; ad-test the best.
- **Gameplay video** before launch: real gameplay, no voice, no music with lyrics, no promo text, no enhanced visuals; 3 uploads/month and rejections count; not shown on Xbox, PlayStation or VR.
- **Never** the default thumbnail (zero Home impressions).

## 2. The pre-launch checklist

Run it as a gate; every box needs evidence (a file, a capture, a funnel screenshot):

- [ ] Grey-box loop confirmed fun by 5+ outside playtesters.
- [ ] First 180 s matches the spec (playbook ch. 06), stopwatch-tested on a phone.
- [ ] Saves bulletproof; receipts idempotent; remotes validated and rate-limited.
- [ ] Onboarding funnel + economy events live.
- [ ] Daily reward, daily challenges, resume card, friend bonus.
- [ ] Bots or a solo mode if the game needs other players.
- [ ] Week-2 update planned and half-built.
- [ ] Thumbnails (2–5 active), icon variants, gameplay video.
- [ ] Starter pack + 5–10 products; regional pricing; odds shown; `PolicyService` checks.
- [ ] Avatar settings match the US 18+ rate plan.
- [ ] Discord with feedback and bug channels.
- [ ] Unique title, description and place file.
- [ ] Audience decision: deliberate 16+ or a Kids & Select plan (100 highly engaged players in 60 days).

## 3. Launch week

- **Friday afternoon** launch (weekend Home traffic). A launch event with "Notify me".
- **Ads small and steady:** ~$10–15/day (30k–60k R$ in total) over 7–14 days. Don't judge the first 24 h. Ads get you tested; they don't rank you.
- **Clips:** 15–20 vertical clips queued; the game visible in the first second; open on the turning point. In-game capture prompts (`CaptureService`) at peak moments. All external links through Share Links.
- **Fix the game every day:** read Feedback and its AI summary; play it; watch small YouTubers play it (search the name, sort by today); ghost-playtest public servers; ship silent same-day patches; keep a daily improvement list.

## 4. The pivot rule (after 1–2 weeks)

Analytics → Acquisition → Home Recommendations vs Sponsored, organic players only:

1. **Zero Home recs → kill** the game and the ads. Archive the reusable modules. Next shot.
2. **Small, flat Home recs → one** major update aimed at the weakest signal. No lift → kill.
3. **Exponential → scale:** first content update ASAP, then weekly.

Turning ads off after the window shows the organic truth: ad players retain worse. A buyout offer for an early, improving game deserves a 12-month upside model first.

## 5. Running it

- **Patches** daily and silent; **updates** weekly → bi-weekly, each aimed at one named signal.
- **Cadence:** Sat launch + plan next → Sun assign → Mon–Wed build → Thu feature-complete → Fri internal + core-player playtest → Sat launch with a live event.
- **Core players:** 8–10 in a private Discord forum; plan and test updates with them; filter their wishes.
- **Anti-habituation:** cap economic inflation (no unbounded giveaways; fix dupes the same day); keep live events bounded (cosmetic chaos, not permanent progression breaks); rotate the *kind* of novelty (mutators, modes, lore, prestige) instead of the size of numbers.
- **Don't:** monetization over gameplay; untested last-minute updates; pleasing everyone; filler updates (one skin); complacency after the first big month.

## 6. Diagnosing

Use the runbook table in playbook ch. 12 with numbers from `analytics-telemetry`. Name the symptom, the likely cause, and **one** fix, then wait a few days for impressions to respond.

## Output

- For packaging: the candidates, the grid-test result, the chosen set.
- For launch: the checklist with evidence, the ad plan, the clip plan.
- For the pivot: the Home-rec numbers, which branch of the rule applies, and the decision.
- For live ops: this week's target signal, the update scope, the event, the risks.

## Next

`analytics-telemetry` for the numbers; `idea-finder` for the next shot after a kill; `brick-by-brick` to build the update.
