# Field notes from 17 developer videos

Condensed notes from the developer videos the playbook cites as [S1]–[S17]. Most figures are self-reported by the developer and dated; treat them as field evidence, not audited data. The source list is in `SOURCES.md` at the plugin root.

## S1 · Proving a hit isn't luck (Sep 2026)

- Solo student developer with a prior hit. The idea came from playing with physics: a part (AlignPosition) that chases you; dodging it was fun before anything else existed. **Prototype the fun first.**
- Build order: movement (run, double jump, dodge) → a round system spawning balls → hit detection (took days).
- Long-term systems: upgrades bought with cash; tool crates unlocking tools (guns, swords, bananas, jetpacks) for variety; a lobby spinner wheel, leaderboard, a practice area; passes + products. ~1 month of development.
- Constant playtesting with Discord fans at every stage, even unpolished.
- Launch: ~7 days of ad credits; a daily improvement list. ~50 CCU, mediocre metrics, poor like ratio. Two more ad campaigns didn't get the algorithm's attention (low Home recs).
- **After 2 weeks, ads off → CCU dropped but metrics rose** (ad players retain worse) → Home recs rose → a 900-CCU weekend.
- A studio offered $24k for 70%. Declined. CCU fell to 300 for a week; significant changes → took off. Added a battle pass, clans, more tools, cosmetics.
- At 2 months: 5,000 CCU on a Wednesday night, 7,000+ weekend peak, 20M visits.

## S2 · Earnings from a template clone (Jan 2026)

- A template clone of a hit (~800–1,000 CCU, fluctuating 200–1,000) made ~30k Robux/day (7-day average), ~$1,000/week via DevEx after about a week.
- Sub-1k CCU can be full-time money. No secret: games "good by Roblox standards" have strong loops, long sessions and reasons to return. Templates work only because they reuse platform-proven loops.
- Join trend communities to see what's moving early. Templates die when late to a trend; the first mover captured most of the money.

## S3 · The four boxes (Sep 2025)

- Four boxes: long playtime, players come back, players spend, clickable (CTR/thumbnail).
- A steal-a template clone at ~1k CCU made 167k Robux in 72 h (~$600 in 3 days; ~$1k the first week).
- The concept carries the game; design around stats. The first winning idea can take months.
- Reskins of a winning concept are a common strategy, but originals outperform copies (first-mover advantage).

## S4 · Why nobody finds your game (~Jul 2026)

- Supply and demand. **Phase 1:** first to market. **Phase 2:** template sellers flood the market → saturated → clones die. **Phase 3:** survivors mutate.
- Roblox's discovery guidance: unique metadata, original imagery and naming; near-identical metadata and place files are no longer prioritized and may rank lower in search.
- Mutation example: "Don't Steal the ___" held ~9.5k CCU while direct "Don't Wake the ___" clones died at 31–700 CCU.
- Blue ocean (uncontested), red ocean (saturated: fishing copies with poor CTR), and survivors with a meaningful twist (ice fishing, cage fishing, fish tank).
- Validate demand: search the fantasy in analytics tools, play what's there, make it 10× better.
- **Purple ocean = high demand + poor execution.** Examples: airport fantasies (many roleplay games, poor execution), firefighters; a hide-and-seek developer saw demand + poor execution.
- Checklist: is the idea clickable, relatable, with a passionate fan base?
- An underserved *audience* is also a blue ocean: emergency roleplay is played heavily by adult first responders.
- The 80/20 method: keep ~80% of a proven loop, innovate ~20% on the core fantasy + one unique mechanic; port proven systems across genres.

## S5 · The June 2026 algorithm change (Nov 2026)

- Since 15 Jun 2026 the algorithm looks at the first 28 days in three windows (D1, D2–7, D8–28): return days, playtime, Robux spend, playing with friends. **Only players from Recommended For You count for ranking;** ads, search and friends don't.
- Example: a steal-a game at 3k CCU with D1 12% and D7 2% is now hurt more.
- Fix: reasons to return on days 2, 5 and 12: a spin wheel with a 1 h cooldown; 3 random daily challenges from a pool of 10, reset every 24 h. Plan the week-2 update before launch.
- QPTR was removed and split into play-through rate and first-play bounce (< 60 s and 1–3 min). **The thumbnail is a promise:** what's on it must show up in the first minute.
- Intentional co-play days are a tier-2 signal (joins, invites, private servers): a cash bonus for playing with a friend + an invite button.
- The gameplay video on the game page autoplays in the recommendation tile; Roblox's tests showed +31% and +39% playtime from recs. Rules: real gameplay, no voice-over, no music with lyrics, no cinematic trailer. ~20 minutes to make: do it first.
- Under-16s see only Kids & Select games: X highly engaged players within 60 days (250, dropping to 100 in Nov 2026). Highly engaged = an older account, has played your game, spent Robux somewhere recently. Or the 50,000 Robux expedited review (refundable).
- Ads help a game get considered faster, but ad players don't count for ranking. ~$10/day for testing.
- Standout games on Home are hand-picked; a nomination form exists.
- A 3k-CCU game of this developer's reported ~$12.5k/month.

## S6 · Every trick for good AI-built games (Nov 2026; sponsored)

28 tips: be specific (a curved katana with a glowing blue edge, not "sword") · talk instead of type · "before you start, ask me 5 questions" · say where and how big · screenshot references beat adjectives · one feature at a time, test, next · never "it's broken": paste the red Output error or record the bug · make the agent test its own game (press Play) + "fidelity passes" · keep a notes file (CLAUDE.md) with rules and style · turn repeated tasks into skills · connect tools by MCP (Studio MCP lets the agent look, click, playtest) · several agents (builder, tester, art, research) with non-overlapping areas · high effort for planning, low for button colors · set permissions before leaving it overnight · save copies before big changes (Version History) · lock an art-style reference first · build UI as a kit · sound is half the feel: replace default sounds · every action: sound + shake + number popup · test on a phone (scalable menus, device emulator) · know your loop: "players do X to get Y to unlock Z" in < 2 sentences · something to do in the first 10 seconds (a fake tutorial match) · all numbers in one config module · saving progress is top priority · show odds on anything random (required for paid random items) · watch someone play and don't help: every explanation is a thing to fix · package like a YouTube video: several icon and thumbnail versions; copy the *structure* of top thumbnails, not the content · ads: $20 burned in 3 days is the worst case; spend smaller amounts over longer so the system learns.

## S7 · Making a game with Claude (Oct 2026)

- The Up-and-Coming tab is flooded with AI slop and Steam copies.
- Claude Code + the Studio MCP connection. Never one-prompt a whole game; short incremental prompts ("every time I walk I get +1").
- Give a competitor's screenshot as the UI reference: "make a UI just like this, speed instead of skill, make the level system work, add the developer product".
- A free Roblox icon pack handed to Claude → it builds UI from it.
- Asking the AI for ideas with full game context produced a loop: races every 2–3 min on a straight track; speed decides distance; distance pays a second currency.
- Don't rely on AI-built maps; always give references for UI. Claude + Blender for low-poly models.
- The whole tutorial game used ~22% of one usage window. Warning: don't make slop; think of something unique.

## S8 · A 100-player AI game that made 2M Robux (Nov 2026)

- Don't expect to be the next mega-hit; don't copy steal-a games. **CCU ≠ profit.**
- An anime incremental (Apr 2026): peak 100 CCU, ~500k visits, 1.9M Robux ≈ $7,000 DevEx; still ~8k Robux/week (and ~92k Robux in the last month, as reported) at ~5 average CCU.
- Why: it targeted teens and adults, not kids. Kids must ask parents for Robux; older players spend more.
- Money for distribution: ads, or the expedited publishing fee to bypass the engaged-player threshold. Without that, the game is shown only to 16+, so **a kids' game under the 16+ restriction is suicide** (a kid-themed game: ads running, 0 CCU, 800 visits). No money for the fee → target 16+ deliberately.
- Saturation: one "throw food for X" thumbnail had hundreds of copies within weeks.
- A niche = profitable + not saturated + monetization designed in + unique.
- Tools: Claude, an Obsidian vault as memory (every system, every analyzed video, VFX, animations), Figma + Figma MCP for thumbnails, icons, UI and cards (250 anime cards in < 1 h with several agents).
- Have the agent read transcripts of other developers' videos into the vault for idea generation. **A strong fantasy is readable from the name and thumbnail alone.**
- Don't take the AI's first idea; check whether a winning game with the concept exists. The incremental's origin: an older incremental (4.9M visits) had died to ~20 CCU → they made a 10× better version with good VFX and a unique summoning system. 2D incrementals are the easiest genre.
- Thumbnails: ~$700 of ads, CTR 5.2–6.9% (average 1–2%, good 3–5%). 100+ thumbnails per game, pick the best 10, run ads on those; QA them side by side. The thumbnail must state the fantasy. Ugly thumbnails can win; it's about the target players.
- Mistake: an anime RNG game, $200 of ads, 1,000 clicks → 25 plays, because there was **no gameplay video on the page**. With a video: 400 clicks → 300 plays; 1,800 clicks → 900 plays.
- Prompting: write an essay → have another model improve the prompt → iterate.
- 500 CCU can make 2M Robux/month with the right audience and monetization. Passes that feel must-buy: autoplay, 2× gems, bundles, spin currency (rerolls): competitive pressure.

## S9 · How the algorithm actually works: 0 → 20,000 CCU (Nov 2026)

- Player sources: Home recs (personalized: finds players of similar games and shows yours if your stats are strong), search, friends, charts, sponsored.
- **Testing ladder:** ~100 to a few thousand Home impressions → good stats → 1–2k/day → 10–15k/day → a few hundred thousand/day. Bad stats at a tier → reversed. Games collapse as fast as they grow; stats often get worse as the audience widens.
- Drop below similar games at any time → shown less. You're graded against rivals; you can fall even if your stats don't change.
- **Funnel order** (most → least important): impressions → click (play-through) → stay past 1 min → stay past 61–180 s → playtime per user → return days D1/D7/D28 → Robux spend, plus co-play and real sessions.
- **Targets:** both bounce rates < 10% (3–4% is incredible). D1 at least 12–13%, aim for 15–20%+.
- If D1 is 3–4% and the game is playable, the core loop is bad: move on (it once took him a month to accept that).
- Competition is per audience pool; too niche = small ceiling; broad-audience games hit huge.
- Small games can win (per-player averages); ad players don't count for ranking; custom thumbnails are required (default = 0 Home impressions); you're graded against rivals.
- Ads give a steady 30–50 CCU (up to 150–200 with good CTR) = steady daily data. TikTok/Shorts give spiky traffic.
- His game: 328 players → 7,628 four days later → ~21,000 within ~2 weeks.
- Where to read it: Creator Hub > Analytics > Acquisition > Home Recommendations.

## S10 · The money niches (Nov 2026)

- Roblox paid developers ~$1.5B in a year (his figure); ~1% make real money.
- The Top Earning chart: anime + FPS are the most profitable niches; a 5k-CCU anime or FPS game with good monetization earns a lot. FPS is the most competitive.
- Other waves at the time: ragdoll games (ragdoll soccer, ragdoll engines, ragdoll MMA). Seasonal timing (holiday-themed games from TikTok trends).
- Copying slop fails because demand is already supplied.
- Target an audience you belong to; don't make games you wouldn't play; be in the community already.
- Anime has endless angles (tower defense, grind RPGs, anime-IP survival). Top earners are years old with strong communities.
- An older-audience case: started with a closed community and testers → YouTubers covered it → big public launch; ~6k CCU but on Top Earning. Audience 30+, permadeath, ~800 Robux paid access, paid clans, customization, cosmetics, revives, reincarnation; not pay-to-win (time required); clan quests needing friends; PvP + clans; replay through new slots and builds. Permadeath suits older players; kids avoid it.
- Formulas: "anime + a proven viral mechanic"; "survive-a + a strong IP community" (a cyberpunk-style survival game at 3k CCU timed to a show's new season).

## S11 · Why your game won't go viral until you fix this (Aug 2026)

- Studio peaked at 24k CCU, averaged 12k for about a month; 10–15 titles released.
- Ads: 30k–60k Robux (~$100–200 in ad credits) in total over 1–2 weeks. The algorithm can't pick up a game that just sits. Minimum ~10k Robux. A large Discord reduces the need.
- **Fixing phase:** during ads, fix the game every day. Release a base version (playable core loop, a hook) and build during the ads.
- Feedback: Creator Dashboard > Analytics > Feedback (likes/dislikes + comments). Play your own game to see where users quit. Lower the comprehension bar: "toddler steps", highlight and push players to items. A friend with fresh eyes.
- **Pivot rule after 1–2 weeks of ads** (Analytics > Acquisition > Home recs vs sponsored):
  1. Zero Home recs → cut the game and the ads immediately; pivot.
  2. Some Home recs but small (1k–5k) → one major update aimed at the weak stat → no big push → cut.
  3. Exponential (5k → 15k → 25k → 50k → 100k/day) → scale: weekly or bi-weekly updates; first update ASAP.
- Patches (silent same-day fixes) vs updates (content).
- A solo "concrete cleaning" game: 5k+ CCU peak, $15–20k/month. Most games take a few weeks to a month; the fastest 4–5 days.

## S12 · The new era of the algorithm (Nov 2026)

- A 16-day-old game reached ~200k CCU and 21M visits, then was gone the same night. Speed matters.
- Of games averaging > 10k CCU (172 that month): in June ~1 in 4 was new; now **half** didn't exist 3 months earlier. Top 50: 5 under a month old, 12 under 3 months.
- Ragdoll games tracked: 8 → 79 in ~5 weeks. Same idea, different result = timing. He called the ragdoll era at its peak in November.
- **Shift 1: building is cheap.** Roblox's text-to-game "Build" tool: 500k+ users in test countries, 70k+ games published, 3 in 4 users had never used Studio. > 80% of top-100 games used AI tools. Ideas are the differentiator: "cheap to build, expensive to stand out". Ship weekend first versions; more shots = more chances.
- **Shift 2: the door is wider.** The top 10's share of playtime fell from ~30% three years ago to ~20%; in Aug, 28% of the top 100 had launched in the last 90 days.
- **Shift 3: pay to be seen.** Per Roblox's CEO, > 70% of the top 100 run sponsored ads. Before spending: do people click? do they stay? Ads don't fix games.
- **Shift 4: adults are the fastest-growing group.** Recommendations differ by age (younger → shorter games; older → deeper, return-driven games). US: 37% of age-checked daily players are 18+; adults spend ≥ 50% more.
- **Shift 5: brands.** "Roblox Everywhere": games as standalone apps, top games first; toy and merch deals owned by developers.
- AI can't tell you what players want now, make them return, or get you onto Home.
- **The 5-minute idea method:** what's growing fastest this week → three new games blowing up on the same idea → make the version nobody made (e.g., "ragdoll + guns"). Next month's hits sit at ~200 CCU today. Ship small and fast; build for older players.
- Mistakes: copying last year's hit; polishing before anyone plays; buying ads before people stay.
- Thumbnail grammar: one focal point, bold colors, an expressive face, little text; "the icon stops the scroll, the title seals the click"; test it in a mock Home grid.

## S13 · How to triple your game's revenue (Dec 2026)

- 10M visits can mean $100k+ or almost nothing depending on monetization. The recommender considers monetization, so good monetization also brings players.
- US 18+ players monetize > 50% higher; there's a higher DevEx rate on their spend. But the under-18 audience is much larger → simple to start, with a skill layer so older players stay.
- Regional pricing on for every product.
- Sequence: show the fun first (tutorial + a dopamine hit) before selling. First offer small: a starter pack, high value, low price.
- Cheap frequent products (revives, steals, base locks, trolls, boosts) can be the #1 revenue line (his revives are his top product) and lead players up the spending ladder.
- Never overhype: an unhappy spender never spends again. < 2% of players spend (Roblox's figure, as quoted) → treat them well; a wide price range.
- Gameplay first; respect free players.
- Study similar games' products. Bigger currency packs = better deal, shown. 2× cash / 2× luck sell worse than cool-looking passes (abilities, tools; not necessarily overpowered). Inconvenience removers do well.
- Presentation: attractive UI, 3D displays, an easy-to-reach shop. Prompt at the right moment (the round-results frame shows an unowned product; can't afford → currency shop).
- Replace weak products, don't pile on. Limited-time countdowns, limited stock, event crates, sales, themed bundles, gifting passes to friends (better than expected). Test prices continuously.

## S14 · Keeping a $131k/month game alive: live ops (Aug–Sep 2026)

- A build-a-base-and-steal game at 21k CCU, run by a producer and a developer partner.
- Philosophy: the player is "usually" right. Studios that milk with pay-to-win kill games.
- **Patches** (daily, on the fly: bugs, exploits, same-day anti-cheat hotfixes, nerfs/buffs, monetization tweaks) vs **updates** (weekly → bi-weekly; each targets specific Home-rec metrics + feedback).
- Data: qualitative (Discord bug reports; the group forum, younger players; the Feedback tab's AI summary), quantitative (Acquisition > Home recs, last 7 days), competitor research, Discord polls.
- Metric targeting examples: **play days** → a build mode (build your base in peace without a private server); sunk cost from hours of base-building. **First-play bounce** → onboarding: confirm the title's promise within 30 s, no cutscenes. **Playtime** → random events + a collection index tied to events.
- You're compared with games that share your players: play them, find what they have that you don't.
- 8–10 core playtesters in a Discord forum; plan updates with them; playtest before going live. Kids aren't game designers: use judgment.
- Look at the Discord server tags your core players wear to see what else they play; ask which old games they loved (one led to a 2018 game with 92M visits).
- **Weekly cadence:** Sat update/event → same-day plan for the next → Sun assign → Mon–Wed build/review → Thu ready → Fri internal + core playtest → Sat launch.
- Do: talk in Discord yourself; test updates; watch tiny YouTubers play your game (search the name, sort by today); an incentivized in-house team; updates that extend content.
- Don't: monetization over gameplay; untested last-second updates; please everyone (giving everyone the rarest pet wrecks the economy); implement every suggestion; get lazy; useless updates (one skin).

## S15 · Getting players fast (Dec 2026)

1. Don't make a game nobody is looking for (a giant RPG or open world nobody searched for). A proven genre + a **real** twist. Roblox pushes close copies down. His near-copy ragdoll game got players but would have pulled more with a twist.
2. The first minute decides first-play bounce. Long loading screens, a 10-button menu, a wall-of-text tutorial = reasons to leave. Test: join on an alt with a timer; not fun in 30 s = fail.
3. Thumbnail + title: a default thumbnail = no Home recommendations at all. The thumbnail must match the game (no fake dragons). The title says what you do; giveaway titles ("free Robux") are pushed down. Put it next to top games; if the eye skips it, fix it.
4. A reason to come back: Roblox looks at 4 weeks. Daily reward, saved progress, updates every 1–2 weeks, more fun with friends.
5. Get your first players yourself: friends, short clips that show the game in the first second, groups and Discords, a small ad. Those players don't count for ranking; they give information. Watch where they leave, fix, repeat.
- Signals are per-user averages; playtime is capped at 60 min per player per day. 100 players who love it can beat 10,000 who leave.

## S16 · If I started Roblox dev again (Nov 2026)

- A first game made because "nobody made one" (no research): 2 servers at peak. A 4-year "dream game" (underestimated scope: datastores, placement systems), a messy codebase, burnout, flop = sunk-cost fallacy. His latest game: Roblox top 500.
- **Lesson 1:** don't build the dream game first. Ship a lot; simple is best (top games are simple); more shots on goal; a small game every couple of weeks avoids burnout; jump on trends early.
- Fast ≠ AI slop; ship fast = skip what doesn't matter.
- **Lesson 2:** you don't know what players want; features you think are huge go unnoticed; a 10-minute thumbnail may beat the "sure banger". Let data drive.
- **Lesson 3:** you don't need an original idea; too original can kill (nobody wanted it). Roblox has its own proven loops (≠ Steam/mobile). Proven mechanics + your own spin. **Proven over time**, not just popular now.
- Trackers that log every game every minute caught games at 1 player (a ragdoll game → 201k peak 8 days later) and 13 CCU (a "for Animals" game → 2.5M 42 days later). ~7,800 new games every 24 h.
- Start today: research emerging games before they peak → a simple proven loop + twist → an MVP of the core loop only → release ASAP → watch behavior (bounce, retention, playtime) → bad numbers: don't invest more, move on.

## S17 · Why Roblox games blow up (~2025)

- Thesis: not UI, datastore code or systems: **the idea.** A strong idea makes everything easier; no polish saves a weak one.
- **Five traits of a viral idea:**
  1. **Simple to explain:** one sentence to a stranger. Players get a split second after clicking. More than ~10 s to "get it" = gone. Depth later; the core loop obvious from the first second.
  2. **Easy to understand:** intuitive without being told ("could they understand it if the game were in Chinese?"). Cluttered UI = fail. Instant control and agency. Needing a tutorial is a red flag.
  3. **Naturally fun:** not gated behind 10 minutes of grind, not pay-to-win. Click → explosion. "If your game requires effort before joy, you're bleeding retention."
  4. **Mass appeal:** kids, teens, nostalgic adults, non-English speakers, bus-ride sessions and all-day grinders, parents playing with kids. Instantly relatable, not dumbed down.
  5. **Retention** (most important): players must feel something is waiting: a rare drop while they're gone, falling behind friends on a leaderboard, 24-hour expiry. (He calls some of these dark patterns himself; see playbook ch. 05 and 13 for where the line is.)
- The algorithm rewards high average playtime, strong retention and non-spammy monetization, because that's what Roblox wants.
- Getting in: small ads to harvest data, 10k–30k Robux over 2–4 weeks, not 100k. Also free: friends, influencers, developer communities, commissions to earn Robux and trust.
