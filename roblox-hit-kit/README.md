# Roblox Hit Kit

**A Claude Code plugin for finding, building, launching and running Roblox games with evidence instead of vibes.**

21 skills that make Claude work like a small, disciplined Roblox studio; a 14-chapter playbook in which every claim has a date and a source; and a production project template (Rojo, strict Luau, ProfileStore, idempotent purchases, remote validation, analytics, client-predicted feel).

Built from 17 developer post-mortems, live chart research, Roblox's documentation (re-checked on 17 Dec 2026), and reward, attention and social-behavior research graded by evidence strength.

---

## Why it exists

AI made building Roblox games cheap. It didn't make *finding the right game* or *finishing it well* cheap. Unguided agents:

- pick ideas from vibes, not from what's rising this week;
- write client-trusting shop code, double-granting receipts and remotes that accept `NaN`;
- ship twenty features at 40%, which players call "AI slop";
- don't know Roblox's 2026 rules: ranking only counts organic Home players, under-16s only see games that clear Kids & Select, R6 forfeits the US 18+ payout rate, reward-for-watching feeds bar a game from under-16s.

This kit encodes the rules, the method and the guardrails so the agent gets them right by default.

## What's inside

```
roblox-hit-kit/
├── .claude-plugin/      plugin.json + marketplace.json (installable from this repo)
├── skills/              21 skills, namespaced as /roblox-hit-kit:<skill>
├── playbook/            14 chapters: platform rules, discovery, psychology, engineering, monetization, launch, live ops
├── templates/           roblox-project/: a ready-to-sync Rojo repo with the core server/client modules
├── examples/            worked runs of the kit on real pitches
├── SOURCES.md           every [S#] / [D#] / [R#] citation
├── VERIFICATION.md      what was checked against Roblox's docs, what was corrected, what's still unverified
└── CHANGELOG.md
```

### The skills

| Stage | Skill | Use it for |
|---|---|---|
| **Decide** | `idea-finder` | Live market research: charts, clone waves, winners vs losers, reference-class odds, a one-page design. Also audits and redesigns someone's pitch |
| **Lead** | `brick-by-brick` | Runs the build as one finished "brick" per session with picture-based quality gates, an anti-slop checker and an economy pacing simulator |
| **Set up** | `project-setup` | Scaffolds the template: Git, Rojo, Rokit, Wally, Selene, StyLua, strict Luau, CLAUDE.md, Studio MCP |
| **Build** | `studio-workflow` · `luau-architecture` · `combat-systems` · `world-level-design` · `asset-pipeline` · `animation-audio-feedback` | Studio MCP loop; typed module architecture; server-authoritative combat (incl. battlegrounds and ragdolls); levels; assets; feel |
| **Protect** | `security-economy` · `datastore-persistence` · `creator-store-security-audit` | Remote validation and rate limits, anti-dupe items, ProfileStore sessions, idempotent receipts, auditing imported assets |
| **Interface** | `game-ux` · `ui-implementation` | First-session UX, design briefs, mobile-first UI |
| **Verify** | `playtest-qa` · `mobile-playtest` · `performance-optimization` · `debugging-bugfix` | Evidence-based playtests, phone checks, budgets, repro-first debugging |
| **Earn** | `monetization-compliance` | Price ladder, the 7 revenue streams, paid-random-item and PolicyService rules, rewarded video, regional pricing, the 18+ rate |
| **Ship & run** | `launch-liveops` · `analytics-telemetry` | Packaging, launch checklist, ad budgets, the kill/update/scale rule, weekly cadence, funnels, journeys, experiments |

Skills hand off to each other ("Next: …"), so a session flows from research to build to verification without you naming every step.

### The playbook

[`playbook/`](playbook/README.md) is the reference every skill reads from: how Home ranks games (with benchmark percentiles from 500+ large games), the publishing gate, payouts, a second-by-second first-session spec, player psychology with **A/B/C evidence grades**, the engineering stack, monetization, packaging, launch, live ops and a symptom → fix runbook. Markers tell you how much to trust each line: **[VERIFIED date]**, **[VERIFY]**, **[SNAPSHOT]**, **[MODELED]**.

### The template

[`templates/roblox-project/`](templates/README.md): `PlayerData` (ProfileStore sessions, migrations, UUID items) · `Receipts` (purchases that can't grant twice) · `RemoteGuard` (validators + per-player token buckets) · `Telemetry` (deduplicated onboarding funnel, journeys, aggregated economy events) · `FeelController` (sound, pitch steps, haptics and UI punch in the same frame as input) · a bootstrap loader and one `Config` for every number.

## Install

**From GitHub** (replace `<owner>` with the account hosting this repo):

```bash
claude plugin marketplace add <owner>/roblox-hit-kit
claude plugin install roblox-hit-kit@roblox-hit-kit
```

**From a local copy** (one session, nothing installed; the folder or the .zip both work):

```bash
claude --plugin-dir ./roblox-hit-kit
```

**For every session without a marketplace:** move the folder under `~/.claude/skills/` (it has a `.claude-plugin/plugin.json`, so Claude Code loads it as a plugin).

Check it loaded: `/plugin` → Installed, or type `/roblox-hit-kit:` and look for the 21 skills.

**For the build skills:** Roblox Studio with its MCP server enabled (*Assistant › … › Manage MCP Servers › Enable Studio as MCP server*) and connected to Claude Code. The research skills work without Studio.

## Try it

```text
/roblox-hit-kit:idea-finder Find the best-evidenced Roblox game idea for a 16+ audience this week.

/roblox-hit-kit:idea-finder Audit this pitch and give me the version with the best odds: <paste>

/roblox-hit-kit:project-setup Start a new game repo called rooftop-brawl.

/roblox-hit-kit:brick-by-brick next brick

/roblox-hit-kit:launch-liveops We launched 10 days ago. Here are our Home-rec numbers: <paste>. Kill, update or scale?
```

Or just describe the task; the skill descriptions route most requests on their own.

See [`examples/battlegrounds-plus1-size/`](examples/battlegrounds-plus1-size/README.md) for a full run: a battlegrounds pitch audited against the 17 Dec 2026 market (31 ragdoll fighters counted by tier, the pitch's main twist found in a live competitor), rescored, and redesigned.

## Principles

1. **Live data beats memory.** Charts are pulled at run time; every stored number has a date.
2. **Roblox's docs beat creators; creators who show analytics beat those who don't.**
3. **Honest odds.** Reference-class ranges, never "80% chance".
4. **The server decides value.** Every remote validated, every purchase idempotent.
5. **Few things, finished.** One brick at a time, gated by evidence and a critic that didn't build it.
6. **"I want to come back" beats "I can't stop."** No pay-to-win, no hidden odds, no reward-for-watching feeds; every retention feature passes a measurement test and a like-ratio test.

## Status

v1.0.0, 17 Dec 2026. Validated with `claude plugin validate --strict`. Facts re-checked against Roblox's docs on that date; see [`VERIFICATION.md`](VERIFICATION.md) for what's confirmed, corrected, cut and still unverified. The Luau template follows the documented APIs but hasn't been run in a live place yet: lint it and playtest before building on it.

No license file is included, which by default means all rights are reserved. Add one before publishing the repo.
