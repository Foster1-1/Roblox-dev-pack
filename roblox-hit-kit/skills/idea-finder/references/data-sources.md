# Live data sources for Roblox idea research

Tested 4 and 17 Dec 2026. Sites change, so if one fails, move on to the next one in its row. Fire independent fetches in parallel. Third-party trackers estimate; Roblox's own pages are the ground truth.

## Charts and trends

| What | Source | How to read it | Quirks |
|---|---|---|---|
| Roblox Trending (daily) | `https://trendoday.com/roblox/trending/YYYY/MM/DD` | WebFetch: "list every game with rank, best, avg, % of checks, new entries" | ~50 ranked + unranked entries; no CCU |
| Roblox Up-and-Coming (daily) | `https://trendoday.com/roblox/up-and-coming/YYYY/MM/DD` | same | same |
| Most played (daily) | `https://trendoday.com/roblox/playing-now/YYYY/MM/DD` | same | same |
| Most played with CCU | `https://endgametools.com/en/roblox/charts`, `https://livecounts.nl/roblox-charts/` | WebSearch snippets or WebFetch | |
| **Clone waves** (games grouped by shared idea, with players, growth, #games, est. earnings) | `https://xyzinnyan.github.io/roblox-clone-waves/` | **Browser only** (JS-rendered; WebFetch returns empty). Snapshot, then read the rest with offset | Earnings = avg CCU × $12–$100 per 1,000 CCU per day (rough). Also lists "trends that left the charts" |
| 7-day risers with age | `https://roterminal.co/rising` | WebFetch: "list every game with age, genre, CCU, growth" | Best source for game age in days |
| New & rising (<60 days) | `https://rostats.io/new` | WebFetch | Only the top 10 per board without Pro |
| 24 h breakouts | `https://rblxdb.com/charts/fastest-growing` | WebFetch | Some creator names merge into the numbers; flag inconsistencies |
| Weekly growth | `https://bloxbunny.com/trending-roblox-games` | WebFetch | May be stale; check the date |
| New games already on charts | `https://bloxlarper.com/new` | WebFetch | |
| Live momentum | `https://rblxstat.com/`, `https://rolearn.dev/discover/trending/` | WebFetch / search snippets | |
| Tracker with history | `https://ccucheck.com` | Mostly paywalled (Pro for emerging games) | |
| Genre boards | `https://www.rotrends.com/genre/action/battlegrounds-fighting` (swap the genre path) | WebFetch: "top games with CCU, created date, rating, avg session" | Good for one genre at a time |

## Per-game history (launch, breakout, peak)

- `https://rowatcher.com/games/<universeId>/<slug>`: live CCU, all-time peak and month, visits, description.
  - Add `/dying` for peak date, 7- and 30-day averages, and a verdict.
- `https://bloxodes.com/stats/games/<slug>`: monthly avg/peak and best rank.
- `https://www.rotrends.com/game/<universeId>`: release date, chart placements with dates, avg session, # passes and dev products.
- `https://profitable.app/roblox/games/<slug>`: like ratio, max server size, revenue estimate.
- Guide/codes sites (allthings.how, sportskeeda, progameguides, destructoid, tryhardguides) are the fastest way to learn **how a game's loop works**. Search: `"<game name>" roblox guide`.

## Roblox itself

- **Search (count copies in a wave):** `https://www.roblox.com/discover/?Keyword=<term>` in the browser. It shows ~40 games with like % and CCU.
  - **Rate-limits after ~2 searches** ("Something went wrong"). Do your most important search first, then switch to web search (`roblox "<keyword>" game`).
- **Game page via WebFetch:** gives the description only (no counts). Good for the exact loop wording.
- **Official info** (the full list with IDs is in `SOURCES.md` at the plugin root):
  - Discovery: `https://create.roblox.com/docs/discovery`
  - Kids & Select: `https://create.roblox.com/docs/production/publishing/kids-and-select`
  - DevEx: `https://create.roblox.com/docs/production/monetization/developer-exchange`
  - US 18+ rate: `https://create.roblox.com/docs/production/monetization/18-plus-devex-rate`
  - Thumbnails and video rules: `https://create.roblox.com/docs/production/publishing/thumbnails`
  - DevForum announcements, about.roblox.com newsroom
- **Benchmarks:** GameAnalytics' yearly Roblox report (`https://www.gameanalytics.com/reports/2026-roblox-report`) for retention, session and spend percentiles.

## Outside Roblox (demand signal)

- Steam / console / mobile versions of a concept (e.g. Mountain Rescue Simulator, 911 Operator) prove the fantasy has demand, even when Roblox has no version yet.
- News about viral games and policy (gamesradar, dexerto, pocketgamer.biz, tubefilter).

## Research budget

- Single idea request: ~8–15 searches/fetches + 2–4 browser pages.
- Always collect: (1) trending + up-and-coming, (2) risers with age, (3) clone waves, (4) one Roblox keyword search for the top candidate wave, (5) lifecycle of 2–3 key games, (6) a competitor check for the final idea.
