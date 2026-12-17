---
name: analytics-telemetry
description: Instrument and read Roblox analytics. Use for onboarding funnels, recurring funnels, journeys, economy and progression events, custom events, experiments (A/B tests with ConfigService), mapping Home-recommendation signals to fixes, and deciding whether to kill, update or scale a game.
---

# Roblox analytics and telemetry

## Goal

Know, per step, where players quit and why, so every update targets one number. Roblox ranks games on per-user signals from organic Home players (playbook ch. 03); this skill wires the game so you can see the same thing.

Reference implementation: `../../templates/roblox-project/src/server/Services/Telemetry.luau`. API details: playbook ch. 08 (checked against the docs, Dec 2026).

## What to instrument (day one)

| Event | API | Steps / fields |
|---|---|---|
| **Onboarding funnel** | `AnalyticsService:LogOnboardingFunnelStepEvent(player, step, stepName, customFields?)` | One step per first-session window: 1 Joined · 2 SawHook (~5 s) · 3 FirstAction (~15 s) · 4 FirstReward (~45 s) · 5 FirstVisibleUpgrade (~120 s) · 6 StartedLoopTwo (~180 s). Custom field: device class |
| **Recurring funnels** | `LogFunnelStepEvent(player, funnelName, funnelSessionId, step, stepName, customFields?)` | Shop: opened → viewed item → prompted → bought. A match: queued → started → finished. New session ID per attempt |
| **Journeys** | `LogJourneyEvent(player, journeyName, nodeName, journeySessionId, customFields?)` | Branching choices: which class, which route, which first upgrade. Configure stages and nodes in Creator Hub first |
| **Economy** | `LogEconomyEvent(player, flowType, currencyType, amount, endingBalance, transactionType, itemSku?, customFields?)` | Every source and sink of every currency |
| **Progression** | `LogProgressionEvent(player, progressionPathName, status, level?, levelName?, customFields?)` | Level/rank/round start, fail, complete |
| **Custom** | `LogCustomEvent(...)` | Anything else worth a chart (e.g., "parried", "ring-out") |

## Rules from the docs

- Funnel events fire **only from the server, in published games**: not from the client, not in Studio. Test by publishing to a private test place.
- Logging step 3 before steps 1–2 marks them complete; a repeated step counts once but still spends rate-limit budget. The template deduplicates per player.
- Journeys: 2–10 stages × 1–10 nodes, names ≤ 50 characters, forward-only progress, a fresh session ID for each repeatable attempt, up to 3 custom fields.
- A global rate limit applies (the exact formula isn't on the event pages). **Never log inside loops or per frame; aggregate and log summaries.**
- Custom fields: at most three (`Enum.AnalyticsCustomFieldKeys.CustomField01.Name` … `03`), string values, at most 8,000 unique combinations. Keep them low-cardinality (device class, cohort, variant), never personal data (names, chat, user-typed text).

## Reading the numbers

Creator Hub → Analytics:

- **Acquisition → Home Recommendations** (organic RFY players, last 7 days): play-through rate, bounce < 60 s and 61–180 s, play days, playtime, co-play, spend. The ranking signals.
- **Onboarding funnel:** fix any step that loses more than ~15% of players, top to bottom.
- **Journeys:** which branch players pick and where each branch leaks.
- **Economy:** sources vs sinks per currency, week over week. Sources outrunning sinks = inflation coming (playbook ch. 12).
- **Feedback:** likes/dislikes, comments, the AI summary.
- **Never compare across 12 Oct 2026** (the impression-logging change).

## Symptom → fix

Use the runbook in playbook ch. 12 (`../../playbook/12-live-ops.md`). Short version:

| Weak signal | First fix to try |
|---|---|
| Play-through rate | Thumbnails (grid test, personalization 2–5 active), gameplay video |
| Bounce < 60 s | Pre-play UI, spawn framing, crashes, delayed feedback |
| Bounce 61–180 s | Dead walking, invisible first reward, paywall before the first win |
| Play days D2–7 | Resume card, offline progress, streak grace day |
| Play days D8–28 | Novelty rotation, co-op, persistent bases, live events |
| Spend | Starter pack after the first win, price ladder, regional pricing |

## Experiments (A/B tests)

- 14–60 days; up to 2 variants + control; prefer one variant at 50/50 on a large rollout.
- Code: `ConfigService:GetConfigForPlayerAsync(player)`, then `GetValue(key)` on the snapshot. `GetConfigAsync()` doesn't apply experiments.
- Default metrics: D1, D7, playtime, ARPU, ARPPU, payer conversion, session time; up to 3 custom metrics from your events.
- Early harm detection (first 24 h, 10,000+ enrolled) flags playtime −10%, ARPU −20%, payer conversion −20%. A sample-ratio-mismatch banner means stop and restart.
- Under ~1,000 DAU, results are weak: test with sequential releases and the funnel instead.

## The kill / update / scale decision

After 1–2 weeks of small, steady ads plus daily fixes (playbook ch. 11):

1. **Zero Home recs** → kill; archive the reusable modules.
2. **Flat, small Home recs** → one update aimed at the weakest signal; no lift → kill.
3. **Exponential Home recs** → scale: weekly updates.

D1 at 3–4% in a working game means a bad core loop.

## Output

- Events added (name, step numbers, fields) and where they fire.
- The current funnel with drop-off per step.
- The weakest signal and the one change aimed at it.
- What to read again, and when (impressions move a few days after a change).

## Next

Feed the findings into `game-ux` (onboarding), `monetization-compliance` (spend) or `launch-liveops` (cadence and pivot).
