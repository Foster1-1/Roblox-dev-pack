# The Roblox Hit Playbook

The reference manual behind every skill in this kit: how Roblox ranks games, what players respond to, and how to build, launch and run a game. Last full pass: **17 Dec 2026**.

Skills load single chapters when they need them. You can also read it front to back (about 45 minutes).

## Chapters

| # | Chapter | Read it when |
|---|---|---|
| 01 | [The business](01-the-business.md) | Setting expectations, choosing a business model |
| 02 | [Platform rules](02-platform-rules.md) | Audience gates, payouts, the 18+ rate, policy lines |
| 03 | [Discovery](03-discovery.md) | Anything about the Home algorithm, metrics, benchmarks |
| 04 | [Picking the idea](04-picking-the-idea.md) | Choosing or judging a game idea |
| 05 | [Player psychology](05-player-psychology.md) | Designing loops, rewards, retention; with evidence ratings |
| 06 | [The first session](06-first-session.md) | Onboarding, the first 3 minutes, core loop design |
| 07 | [Lessons from the hits](07-lessons-from-hits.md) | Comparing against 2025–26 breakouts |
| 08 | [Engineering](08-engineering.md) | Toolchain, AI workflow, architecture, data, networking, feel, performance |
| 09 | [Monetization](09-monetization.md) | Products, prices, the 7 revenue streams, random-item rules |
| 10 | [Packaging](10-packaging.md) | Title, icon, thumbnails, gameplay video |
| 11 | [Launch](11-launch.md) | Ads, clips, checklist, the 12-week plan, the pivot rule, experiments |
| 12 | [Live ops and diagnostics](12-live-ops.md) | After launch: cadence, anti-habituation, the symptom → fix runbook |
| 13 | [Compliance](13-compliance.md) | Roblox policy and youth-protection law, in one table |
| 14 | [Reference](14-reference.md) | Mistakes that kill first games, glossary, keeping this current |

Sources are listed in [`../SOURCES.md`](../SOURCES.md). What was checked, when, and what was cut is in [`../VERIFICATION.md`](../VERIFICATION.md).

## How to read the markers

| Marker | Meaning |
|---|---|
| **[VERIFIED 2026-12-17]** | Checked against the primary source (Roblox docs, DevForum, the original report) on that date |
| **[VERIFY]** | Not yet checked against a primary source. Check it before you rely on it |
| **[SNAPSHOT]** | Dated market data. It goes stale within weeks; pull it live |
| **[MODELED]** | An illustrative calculation, not a measurement. Never present it as data |
| **[S#]** | A creator video (field notes from developers who show their numbers) |
| **[D#]** | A Roblox doc, DevForum post or newsroom article |
| **[R#]** | Research, industry reports, tools and other web sources |

When a creator's advice conflicts with Roblox's documentation, the documentation wins. When two creators conflict, prefer the one who shows analytics.

## The one-page version

1. **Roblox is a hit-finding machine, not a "make one great game" platform.** Winners ship small, measure, and kill losers fast. Developers who build one multi-year dream game tend to flop; developers who take 10–15 cheap shots find the hit [S11][S16].
2. **The idea is most of the outcome.** A strong idea can be explained in one sentence, understood without a tutorial, is fun in the first 10 seconds, appeals broadly, and gives a reason to come back tomorrow [S17].
3. **Only players who arrive through Home recommendations count for ranking.** Ads, search, friends and TikTok get you tested and give you data; they don't rank you [D1].
4. **The funnel, in order:** thumbnail click → survives 60 s → survives 1–3 min → plays long (credit capped at 60 min per user per day) → returns on D1 / D2–7 / D8–28 → plays with friends → spends [D1].
5. **Targets:** first-play bounce under 10% (3–4% is elite); D1 retention 12–13% minimum, 15–20%+ to scale [S9]. For scale: the median large Roblox game has D1 10.3%, D7 1.6%, D30 0.5% [R1].
6. **Proven loop + real twist.** Not an original genre (nobody searches for it), not a near-copy (Roblox deprioritizes them [D1]). **Change the verb, not the noun:** winners change how you play, losers change only the setting.
7. **Launch with a small, steady ad budget, fix the game daily, then apply the pivot rule:** zero Home recs → kill; small Home recs → one targeted update, then decide; exponential Home recs → scale [S11].
8. **Know your audience gate on day one.** New games reach age-checked 16+ players by default. Under-16s need Kids & Select: 100 highly engaged players in 60 days plus account steps [D2]. Use R15 (or a qualifying custom/no avatar) to keep the higher US 18+ payout [D4].
9. **Design for wanting, not compulsion.** Dopamine tracks surprise and anticipation, not pleasure. Uncertainty, mastery, collection, mystery and friends build durable D28; compulsion builds a spike, a ban risk and a bad like ratio (chapter 05).
10. **Use AI to build, not to think.** An agent with Studio MCP builds the game. Taste, idea selection and live ops are the edge, and nobody can automate "what players want this week" [S12].
11. **Every number here has a date and a source.** Pull markets live; re-check rules before launch.
