# 03 · Discovery: how Home ranks games

## Two stages

Home's "Recommended For You" (RFY) works in two stages [D1][D23][S5][S12]:

1. **Retrieval** builds the candidate set. Plays from *any* source count here: ads, TikTok, Discord, search, friends. A new game needs only a small number of plays to qualify.
2. **Ranking** orders the personalized Home slots using signals **only from players who joined organically from RFY on Home** [VERIFIED 2026-12-17]. Engagement from ads, friends, search or anything else is not counted at this stage. Signals are **per-user averages**, so a small game can outrank a big one.

## The signals

[VERIFIED 2026-12-17 against D1.] QPTR was retired on 15 Jun 2026 [D25].

| Tier | Signal | What it measures | Your lever |
|---|---|---|---|
| Most important | Play-through rate (PTR) | How often RFY viewers start playing | Thumbnail, title, gameplay video (ch. 10) |
| Most important | First-play bounce rate (negative) | Leaving in < 60 s, and in 61–180 s, on the first session | No pre-play UI, core action within seconds, no mobile crashes (ch. 06) |
| Most important | Play days per user | Days played in D1, D2–7, D8–28 | Offline progress, restocks, resume cards, weekly updates |
| Most important | Playtime per user | **Capped at 60 minutes per user, per game, per day** | "One more round" pacing; AFK time past the cap earns nothing |
| Important | Intentional co-play days per user | Joining friends, invites, private servers | Friend bonuses, squad roles, small servers |
| Important | Qualified play sessions per user | Real sessions; misclicks filtered | Several short sessions a day |
| Important | Spend days per user | Days a user spends Robux | Cheap impulse products |
| Important | Robux spent per user | Average spend | A full price ladder |

Rules that follow:

- **Per-user averages mean small games can win.** 100 players who love the game beat 10,000 who bounce [S15].
- **You are graded against similar games.** If rivals improve, you lose distribution even when your own stats don't change [S9].
- **No permanent penalty for a weak debut.** After you patch, the system re-tests on fresh players [S12].
- **Retention and monetization together** earn more reach than either alone [S13].
- **A custom thumbnail is required** for Home impressions; near-copy metadata and place files are deprioritized [D1].
- **Genre tags don't rank you;** behavior does. Keywords still matter for search.
- **Measurement changed on 12 Oct 2026.** Impressions, clicks and plays are logged through a new pipeline (platform-wide PTR looks slightly lower). Never compare analytics across that date directly [D24] [VERIFY details].

## The testing ladder

1. A small test group: ~100 to a few thousand Home impressions.
2. Good stats → 1–2k impressions/day.
3. → 10–15k/day.
4. → a few hundred thousand/day.

Each rung re-measures you against a wider, less targeted audience, so stats usually get worse as you climb. Bad stats at any rung reverse you, and **a game collapses as fast as it grows** [S9]. Changes show up in impressions a few days later, so don't react to a single day.

## Targets

| Stage | Metric | Bad | OK | Good | Elite | Basis |
|---|---|---|---|---|---|---|
| Click | CTR on ads | < 1% | 1–2% | 3–5% | 5–7% | [S8] |
| First minute | Bounce < 60 s | > 25% | 10–25% | < 10% | 3–4% | [S9] |
| Minutes 1–3 | Bounce 61–180 s | > 25% | 10–25% | < 10% | 3–4% | [S9] |
| Next day | D1 retention | < 5% (broken loop) | 12–13% (minimum to grow) | 15–20% | 20%+ | [S9]; median big game 10.3% [R1] |
| Week | D7 retention | < 1.5% | ~2–3% | 3–5% | 5%+ | median big game 1.6% [R1]; [S5] |
| Session | Average session | < 7 min | ~10 min | 12–15 min | 15 min+ | percentiles of [R1] |

### Benchmarks from 500+ large Roblox games

[R1, GameAnalytics 2026 Roblox Benchmark Report: 500+ titles with 1M+ MAU, 1 Aug 2025 – 31 Jul 2026, 4.76B sessions. VERIFIED 2026-12-17.]

| Metric | p25 | p50 | p75 | p90 | p95 | p99 |
|---|---|---|---|---|---|---|
| D1 retention | 8.4% | **10.3%** | ~12.9% | ~15.9% | — | 22.2% |
| D7 retention | 1.0% | **1.6%** | — | — | — | 9.1% |
| D30 retention | 0.3% | **0.5%** | — | — | — | 4.7% |
| Session length (min) | 7.3 | **9.8** | 12.0 | 14.7 | 16.6 | 21.1 |
| Sessions per day, per game | 1.34 | 1.56 | 2.07 | 3.22 | 4.06 | 8.30 |
| Spend per paying player | — | $0.81 | $2.75 | $8.88 | $20.31 | $86.36 |
| ARPPU per game | $0.32 | $0.70 | $1.25 | $2.33 | $4.80 | $55.31 |

(The report gives the D1 p75/p90 values only as a suggested 12.9–15.9% range.) **3.80% of tracked players paid anything.**

How to use it:

- The creator target of D1 ≥ 12–13% (and 15–20% to scale) [S9] sits at roughly the **75th–90th percentile of games that already have 1M+ MAU**. It's a demanding bar, and the right one.
- **Don't compare with mobile app-store games.** Their benchmarks come from a different population.
- **Benchmarks are genre-relative.** 90th-percentile playtime in battlegrounds can exceed 40 minutes versus ~15 in simulators [S12]. Compare against your own genre.
- **Rule:** if D1 is 3–4% and the game isn't buggy, the core loop is bad. Move on [S9].

## Where to read your numbers

Creator Hub → your game → Analytics:

- **Acquisition → Home Recommendations** (last 7 days): the ranking signals, filtered to organic RFY players. This is the screen the pivot rule reads (ch. 11).
- **Onboarding funnel and Journeys:** where new players quit, from your own `AnalyticsService` events (ch. 08).
- **Feedback:** likes/dislikes, comments, and an AI summary ("See full report") [S14].
