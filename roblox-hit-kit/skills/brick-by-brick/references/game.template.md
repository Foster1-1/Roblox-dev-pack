# The game: <working title>

Copy to `studio/game.md` at brick 0 and fill in with the owner. Keep it to two pages. If brick 4 fails its test, this idea dies.

**One sentence:** <what the player does, what they get, what it builds toward>

## Why this one

Dated snapshot from the `idea-finder` skill. Re-check before launch.

- <the wave or demand cluster, with live numbers and dates>
- <what the winners in it changed; what the losers did>
- <the competitor check: searches run, sorted by newest, and what they found>
- Warnings: <what's cooling, who could copy it, what's hard to build>

## The goal

<The long-term goal in one line. If a tester can't say it after four minutes, that's the first bug.>

| Milestone | Target value | About when (from `pacing.py`) |
|---|---|---|
| <first> | | ~4 min |
| <second> | | ~10 min |
| <…> | | |

## The core mechanics

All of them finished; nothing else has to exist. Three to six, each a sentence:

1. <the verb, and why the player's skill matters>
2. <what goes wrong, and how it's always traceable to a player choice>
3. <the decision under pressure>
4. <how the player is graded or watched>
5. <the server-wide moment>

## The loop (about a minute)

1. <arrives>
2. <acts>
3. <payoff>
4. <keeps something>
5. <invests it>

## The flight / match / run, beat by beat

| Moment | Tests | When it fails |
|---|---|---|
| | | |

**How to code it.** The server rolls every outcome when the action is committed and sends the result list to all clients; clients only play it back. Nobody can cheat it, and everyone sees the same thing.

## First 30 seconds

- 0 s: <spawn facing the fantasy; no menu>
- 4 s: <one glowing target>
- 15 s: <the first payoff button>
- 20 s: <the first payoff: always the same, always good>
- 45 s: <the second round adds pressure>

## Coming back

- **Tomorrow:** <offline progress, the resume card>
- **This week:** <collection, daily challenge, forgiving streak>
- **This month:** <the long goal, ranks others can see, weekly novelty>

## Friends

<How two players are better than one; how it still works alone.>

## Money

Fixed prices, listed in `content.md`. Nothing that wins. No paid randomness unless odds are shown and `PolicyService` is honored.

## Who can see it

<16+ launch, or the Kids & Select plan (100 highly engaged players in 60 days + account steps). Avatar plan for the US 18+ rate (R15 Only / custom rig / no avatar).>

## How it is cheap to build

<The shortcuts: one map, kit meshes, no physics where a path will do, outcomes pre-rolled on the server.>

## Never

<The scope traps, e.g.: free-form building, real vehicle physics, combat, pets, trading, crates, a city, anything added because it was quick to generate.>

## Honest score and odds

<x>/40 on the playbook scorecard (ch. 04), per criterion. Reference-class odds for ~1k+ and 10k+ steady CCU, with the evidence.

## If it dies: the next shots on the same engine

1. <same systems, different fantasy>
2. <…>
