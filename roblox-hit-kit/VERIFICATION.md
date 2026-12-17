# Verification log

What was checked, against what, on which date; what was corrected; what was cut; and what hasn't been tested yet. Update this file whenever you re-check something.

## Inputs merged

1. **The Roblox Hit Playbook** (Dec 2026): 17 developer videos + live chart research.
2. **Modern Roblox Game Development Blueprint** (43 pages): engineering stack, monetization streams, roadmap.
3. **Roblox 2026 Neuro-Engineering Playbook** (84 pages): research on attention, reward and social behavior mapped onto Roblox's signals, plus two Luau modules.

All three were read in full. Personal content, game picks that weren't part of the method, broken PDF text and modeled figures presented as data were removed (details below).

## Checked against primary sources on 17 Dec 2026

| Area | What was confirmed | Source |
|---|---|---|
| Discovery | Signal list and tiers; ranking uses only organic RFY players; 60-min playtime cap; custom thumbnail required; near-copies deprioritized | D1 |
| Kids & Select | 100 HEP in 60 days; verification (facial age estimation < 18, ID 18+), 2FA; fee or 2 months of Plus/Premium; questionnaire ratings; **expedited review 50,000 R$**, refunded 90 days after eligibility or after payment; the 16+ path | D2 |
| Reward-driven feeds | The three-part test; Kids & Select scope; rewarded video ads exempt | D21 + press |
| DevEx | 0.0038; 30,000 R$ minimum; eligibility; monthly cadence and processing times | D3 |
| US 18+ rate | 0.0054 from 8 Jun 2026; qualifying purchase types; avatar rules; R6 ineligible; no-avatar games qualify | D4 |
| Paid random items | PolicyService fields; odds rules; indirect purchases; pity; ad rewards | D5 |
| Subscriptions | 70% → 100% from month 2 (local currency); availability and verification limits | D6 |
| Creator Rewards | Daily Active Spender payout; Audience Expansion terms | D7 |
| Regional pricing | 70% floor; per-product behavior; `GetUsersPriceLevelsAsync`; caching; arbitrage guidance | D8 |
| Roblox Plus | Referral bounty, discounts paid by Roblox, private-server payouts, Robux transfers, APIs | D9 |
| Rewarded video | Eligibility, reward rules, exclude-likely-spenders, availability API, EPM payouts | D10 |
| Thumbnails/video | Counts, size, personalization (2–5, +8.5% average), safe zone, video quota and rules, content limits | D11 |
| Experiments | Duration, splits, metrics, early harm detection, SRM, ConfigService requirement | D12 |
| Analytics | Funnel rules; journey rules; API signatures; custom-field keys and limits; economy and progression enums | D13, D14, D15, D28, D29 |
| Studio MCP | Setup path and the 33 official tools | D16 |
| CaptureService | Method list and signatures | D17 |
| Haptics | `HapticEffect` Custom type, `SetWaveformKeys` (ms, 0–1), samples parent to Workspace; `PressHapticEffect` | D18 |
| Audio | `AudioPlayer.Asset` (AssetId deprecated), `Play`/`Stop`/`TimePosition`, the output sample; `Wire` properties | D19, D30 |
| Age checks | `PromptAgeCheck()` and `AgeChecked` (`AgeCheckStatus`) exist | D20, D29 |
| Server Authority | Full release for all games | D22 (search result; the post itself redirected) |
| ProfileStore | `New`, `StartSessionAsync` (Cancel/Steal), `LastSavedData`, `SessionLoadCount`, `OnSave`/`OnLastSave`/`OnSessionEnd`/`OnAfterSave`, `Reconcile`, `EndSession`, `AddUserId`, `MessageHandler`, `Save` | R3 |
| BlinkBlox | Exists (Blink fork, 27 Sep 2026), rate/burst buckets, size caps, quantization, drop handler, Rokit/pesde install | R5 |
| Rojo | Latest release 7.7.1 | R7 |
| Knit | Archived 31 Jul 2024 | R4 |
| Benchmarks | Every GameAnalytics figure used | R1 |
| Million-player curse | 28 games, median −90.9%, 16 lost ≥ 90%, 8 still ≥ 100k; per-game examples | R2 |
| Claude Code plugin format | `.claude-plugin/plugin.json`, `skills/<name>/SKILL.md`, `marketplace.json` with `source: "./"`, install commands | Claude Code docs (plugins/create, plugins/publish, skills) |

## Corrections to the input documents

| # | Input said | Correct (17 Dec 2026) |
|---|---|---|
| 1 | Reward-for-watching feeds "banned platform-wide" | A **Kids & Select eligibility** rule (all three conditions together); rewarded video ads exempt |
| 2 | Expedited review refunds "not automatic" | Docs: refunded automatically after 90 days (developer reports of delays noted separately) |
| 3 | 18+ custom rig needs "≥ 15 joints" | Main spec: ~12 limb parts/joints + torso ≥ 2 + full bipedal motion; the FAQ also accepts > 15 joints or parts. Meet both |
| 4 | Skills call `set_active_studio` | No such tool in the official Studio MCP list |
| 5 | Module code sets `AudioPlayer.AssetId` | `AssetId` is deprecated; use `Asset` |
| 6 | Wires set `SourceName = "Output"`, `TargetName = "Input"` | Pin names aren't documented; the official sample sets only the instances, and so does the template |
| 7 | Funnel steps "must be sequential" | Skipping a step auto-completes the earlier ones; repeats count once |
| 8 | Analytics rate limit "120 + 20 × CCU per minute" | Not on the event pages; kept as unverified, and the template aggregates instead |
| 9 | Server Authority "Client Beta" | Full release |
| 10 | `PromptAgeCheck` limited to 1 prompt per 15 min, unsupported on console/VR | Not documented; removed as a fact |
| 11 | Plus: "10–20% subsidized discounts", "payouts up to 70%, cap 100 R$/mo" | Roblox pays the discount (10% for two months, then 20%); private-server share 70% capped at 100 R$ per subscriber, with play-time and top-5 conditions |
| 12 | "Only 5 of 20 established games held above 100k six months post-peak" | The study reports 8 of 28 averaging ≥ 100k in Sept 2026 |
| 13 | GameAnalytics D1 p75 12.9%, p90 15.9% | Given only as a suggested 12.9–15.9% range |
| 14 | In-game UGC excluded from the 18+ rate | The 18+ page lists products, passes, subscriptions and private servers and says nothing about UGC |
| 15 | "Knit's author advises against new adoption" | The repository is archived; no explicit statement found in the README |
| 16 | Playbook draft: "the Grow a Garden creator built 30–40 games" | The developer who scaled it says so |

## Cut, or kept only as labeled illustrations

- **Modeled numbers presented as data in the neuro document:** per-cohort per-second discount rates and the resulting 21.7% / 30.5% / 45.5% values (kept once, labeled [MODELED], with why); crowding percentages for icon sizes; payout scenarios ($11.3k–26.2k at 500 CCU); ROAS (417.8%, 1,070.3%), LTV and Ads Manager cost-per-play figures from an unknown source; the Audience Expansion example ($1,596–1,995 from a 5M-view push).
- **Agency marketing figures:** thumbnail-personalization lifts of +70–180% reported by a growth agency.
- **Third-party genre scores** (0.20–0.72 "opportunity scores"): summarized in one line as low-confidence, numbers not reproduced.
- **Causal language about brains** ("hijacking", "rewiring"): rewritten as associations with evidence grades (playbook ch. 05).
- **Personal content and specific game picks** from the input documents (the authors' own ideas, schedules and background). The method stays; the example in `examples/` uses a public pitch instead.
- **Broken PDF text:** `[span_…]` fragments, raw LaTeX, garbled amounts.

## Still unverified (marked [VERIFY] in the text)

RDC 2026 earnings figures and their time windows; the Q3 2026 age mix; the platform mobile share; the Kids & Select publishing-fee amount; developer reports of stalled expedited reviews; Jumpstart/Incubator terms; Roblox Wallet, pre-roll ads, Roblox Everywhere and the brand-deal revenue share; the Oct 2026 measurement-change details; Script Sync status; the new type solver's release date; Server Authority setup properties after full release; how Studio MCP targets one of several open Studios; draw-call/triangle and 800 MB memory budgets; the duplication-exploit trading shutdown; like-ratio thresholds (~70% / ~88%); the gameplay-video +39% playtime figure; early-testing limits; ad credit rules and cost-per-play benchmarks; clipping-bounty rates; peak figures in ch. 07 not covered by R2; the regulatory summaries in ch. 13; video IDs for S6, S13, S15.

## Not yet tested

- **Luau template modules:** written against the docs above and reviewed by hand, but not type-checked or run: the Luau toolchain wasn't available in the build environment. Before relying on them: `selene src`, open in Studio with the type checker on, press Play, read the console, and test a developer-product purchase in Studio's test mode.
- **`example_crate.py` + `prop_finish.py`:** run with Blender 5.3.1 (the `bpy` module): both pieces finish with no problems (772 and 260 triangles), export to FBX, and render a contact sheet.
- **`slop_check.luau`, `side_by_side.py`:** carried over unchanged from the earlier working skills.
- **`pacing.py`:** run; the example economy passes all four targets.
- **All Luau files:** a block-balance and bracket-balance smoke test passes (not a substitute for the type checker).
- **Plugin manifests:** `claude plugin validate --strict` passes on the folder (21 skills found), and the zip loads with `claude --plugin-dir` (Claude Code 2.1.352).
- **Research papers (R8–R48):** findings come from the merged documents' citations and are graded by study design; the papers weren't re-read for this release.
