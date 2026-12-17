# 11 · Launch

## Off-platform clips

- **TikTok / Shorts / Reels:** show the game in the first second, open on the turning point, keep it short and funny, record clean in-game audio, crop vertically without covering chat bubbles [S15].
- **Build clip moments into the game.** `CaptureService` can take screenshots (`TakeScreenshotCaptureAsync`), record video (`StartVideoCaptureAsync` / `StopVideoCapture`), and prompt the player to share (`PromptShareCapture(content, launchData, onAccepted, onDenied)`) or save to their gallery (`PromptSaveCapturesToGallery`) [D17] [VERIFIED 2026-12-17]. Trigger them at peak moments: a clutch escape, a 0.2% drop, a finisher.
- **Route every external link through Creator Hub Share Links,** so you can track it and earn Audience Expansion rewards (ch. 09).
- Once retention is solid, **micro TikTok creators** usually beat expensive YouTubers on return [S12]. Clipping-bounty platforms pay creators per 1,000 views [VERIFY rates].
- External plays feed the retrieval stage (ch. 03). They don't rank you; they get you tested.

## Ads: small, steady, over time

| Source | Budget |
|---|---|
| [S16] | 10k–30k R$ over 2–4 weeks |
| [S11] | 30k–60k R$ (~$100–200 in ad credits) over 1–2 weeks; minimum ~10k R$ |
| [S5] | ~$10/day for testing |
| [S6] | Worst case: $20 burned in 3 days. Spread spend so the system can learn |
| [S9] | Steady ads → a steady 30–50 CCU (150–200 with good CTR) = clean daily data |

- **Ads don't fix games.** Confirm people click and stay before spending [S12].
- **Ad players retain worse.** One developer turned ads off after 2 weeks; CCU dipped, metrics improved, and Home recommendations then carried a 900-CCU weekend and later 5–7k CCU [S1].
- Don't judge a campaign during its first ~24 h learning phase. Converting Robux to ad credits can't be undone [VERIFY].
- Roblox publishes cost-per-play benchmarks by campaign objective in Ads Manager; cold "acquire new users" spend pays off only once retention and spend per user are strong [VERIFY current figures].

## Pre-launch checklist

- [ ] Core loop fun in a grey box, confirmed by 5+ outside playtesters.
- [ ] First 180 s matches the spec in ch. 06, stopwatch-tested on a phone.
- [ ] Saves bulletproof (ProfileStore); receipts idempotent (ch. 08).
- [ ] The server validates every remote; rate limits on.
- [ ] Onboarding funnel and economy events live (`Telemetry.luau`).
- [ ] Daily reward, daily challenges, a resume card and a friend bonus in.
- [ ] Bots or a solo mode if the game needs other players (ch. 06).
- [ ] Week-2 update planned and half-built.
- [ ] 10+ thumbnails and 3+ icons ready to rotate, 2–5 active for personalization; gameplay video uploaded.
- [ ] Starter pack + 5–10 products live; regional pricing on; odds shown; `PolicyService` checks in.
- [ ] Avatar settings match the 18+ rate plan (R15 Only, or a qualifying custom/no-avatar setup).
- [ ] Discord server with feedback and bug channels.
- [ ] Unique title, description and place file (not a near-copy).
- [ ] Decision made: Kids & Select route or deliberate 16+ (ch. 02).

## A 12-week roadmap

Adjust to your team. An AI-assisted solo developer on a small genre can compress weeks 1–9 a lot.

1. **Weeks 1–2: grey-box core loop.** Set up the template (Git + Rojo + Rokit + CLAUDE.md + Studio MCP). Build only the one-sentence loop. Verify the 0–5 s fantasy, a first action by 15 s, and local feedback within 2 frames. Playtest with 5–10 people; Roblox's early-testing access lets you invite a small group of age-checked friends into the unreleased game [VERIFY limits]. Run silent phone tests.
2. **Weeks 3–5: backbone.** ProfileStore, idempotent receipts, item UUIDs, validated networking, Server Authority if movement matters, `FeelController`, `Telemetry`, avatar compliance, a mobile HUD tested on a real low-RAM phone (no out-of-memory crash in 20 minutes).
3. **Weeks 6–7: social glue, economy, clip hooks.** Co-op roles, persistent bases, resume cards, offline timers, the monetization stack with `PolicyService` checks, regional pricing, rewarded video (with likely spenders excluded where it applies), capture triggers.
4. **Week 8: closed beta.** Read the onboarding funnel and journeys; fix every step that loses more than ~15% of players; confirm the audience plan. Consider Roblox programs (Jumpstart, Incubator) if eligible [VERIFY].
5. **Week 9: packaging.** Grid-test thumbnails, record the video, schedule a launch event with "Notify me", set up Share Links, queue 15–20 vertical clips.
6. **Week 10: launch on a Friday afternoon** (weekend Home traffic). Clips + Discord + a small, steady ad test spread over 7–14 days. Start the daily fixing phase.
7. **Weeks 11–12: ads off, read organic data, apply the pivot rule,** start the first experiment, lock into a weekly update cadence (ch. 12). Submit big seasonal events for featuring [VERIFY].

## During the ad window: fix the game every day [S11]

1. Read Feedback (and the AI summary).
2. Play your own game.
3. Watch small YouTubers play it (search the name, sort by today) [S14].
4. Ghost-playtest public servers [S5].
5. Ship patches the same day, unannounced.
6. Keep a daily improvement list [S1].

## The pivot rule (after 1–2 weeks of ads) [S11]

Check **Analytics → Acquisition → Home Recommendations vs Sponsored**, filtered to organic players:

1. **Zero Home recs → kill the game and the ads now.** Archive the reusable modules. Next shot.
2. **Some Home recs but flat (e.g., 1k–5k impressions/day) → one** major update aimed at the weakest signal (bounce → onboarding; D1 → daily systems; playtime → events and collections). No real lift after it? Kill.
3. **Exponential (5k → 15k → 25k → 50k → 100k/day) → scale:** first content update as soon as possible, then weekly or bi-weekly.

Also: **D1 at 3–4% in a working game means a bad core loop.** Don't spend a month on it [S9].

**If a studio offers to buy an early game,** model its 12-month upside first. One developer turned down $24k for 70% of a game that was improving organically, and it later reached 5–7k CCU [S1].

## Experiments (A/B tests)

[VERIFIED 2026-12-17 against D12.]

- Run for **14–60 days**; up to **two variants plus a control**; you set a rollout % and the split. Prefer a simple 50/50, one variant against control, on a large rollout.
- Default metrics: D1 and D7 retention, playtime, ARPU, ARPPU, payer conversion, session time. You can add up to 3 custom metrics from your custom, economy or funnel events.
- **In-game experiments need code:** `ConfigService:GetConfigForPlayerAsync(player)`, then `GetValue()` on the snapshot (`GetConfigAsync()` doesn't apply experiments). Matchmaking experiments need no code; one at a time.
- **Early harm detection** in the first 24 h flags playtime −10%, ARPU −20% or payer conversion −20% (only when the whole confidence interval is below the threshold, and only after 10,000+ players are enrolled). Don't use it for launch decisions.
- **Sample ratio mismatch** (players not split in the expected proportions) shows a banner: stop and restart the experiment.
- Games under ~1,000 DAU may struggle to get useful results. Before that, test with sequential releases and the funnel.
