# 05 · Player psychology

This chapter turns reward, attention and social research into design rules, and grades how much each finding can carry. Most game-design writing skips the second part. Don't.

## Read this first: what the evidence can and can't do

- **Most short-form-video and screen-time research is correlational.** It shows associations, often from cross-sectional surveys. It doesn't show that apps rewire brains, and causality can run both ways [R8].
- **Much reward neuroscience comes from animals or small human samples.** The mechanisms are solid; the step from "dopamine neurons in a monkey" to "your egg-hatch animation" is an inference.
- **Use it to make better guesses, then let your analytics decide.** A rule from this chapter that your funnel contradicts loses.

**Evidence grades used below:**

| Grade | Meaning |
|---|---|
| **A** | Replicated widely, or a meta-analysis |
| **B** | Solid lab findings with limited replication, small samples, or mostly animal work |
| **C** | A single study, a preprint, or a theory-level review |
| **M** | Modeled: a calculation for illustration, not data |

## 1. Attention and cognitive limits

| Finding | Grade | Design rule |
|---|---|---|
| Short-form video use is associated with poorer cognition (r = −0.34), inhibitory control (−0.41) and attention (−0.38): meta-analysis of 71 studies, 98,299 participants, no moderation by age [R8] | A (association only) | Assume no patience. Show the fantasy before asking for anything |
| Average focus on one screen fell from ~75 s (2012) to ~47 s mean / ~40 s median in workplace logging studies [R9] | B | A new beat (reward, reveal, threat, choice) at least every 30–40 s in the first minutes |
| In one viewing study, ~70% of views ended before 20% of a ~35 s clip, i.e. around 7 s (n = 50, preprint) [R37] | C | Something must move and invite action at second 0 |
| Working memory holds 3–5 chunks in young adults and fewer in young children [R10] | A | One active cue on screen. Teach one verb at a time. Four HUD elements while playing |
| Cognitive load: split attention (text panel here, target there) and redundant narration overload learners; guidance should fade as skill grows [R38] | A | Put the prompt on the 3D target, not in a panel. Never explain an obvious icon. Remove hints after the player has done the thing twice |
| Delay discounting is hyperbolic, V = A / (1 + kD), and steeper in adolescents than adults (N = 935, ages 10–30) [R28] | A | Land the first reward within 5–15 s |
| Per-second discount rates of 0.06 / 0.038 / 0.02 for under-13 / 13–17 / 18–34 cohorts, giving 22% / 31% / 45% of a reward's value left if it arrives at 60 s | **M** | Illustration only. The empirical k values were measured on money over days, not game rewards over seconds |
| Adolescents discount less when they wait on behalf of a close friend (fMRI, 2024) [R39] | C | Co-op goals and "your squad's chest" make waits tolerable |

## 2. The reward system

| Finding | Grade | Design rule |
|---|---|---|
| **Reward prediction error.** Phasic dopamine signals the gap between the reward received and the reward expected. A fully predicted reward produces almost no signal; a worse-than-expected one dips below baseline [R11] | A | Vary reward size. Deliver surprises (rare drops, big multipliers). A flat daily stipend stops motivating within days |
| **Tonic dopamine and vigor.** The average reward rate sets how fast and hard animals act; long empty stretches lower vigor [R40] | B | Dense rewards early. No empty walks, no dead waiting timers in the first session |
| **Wanting is not liking.** Dopamine drives cue-triggered *wanting*; *liking* (pleasure) comes from small opioid "hotspots". Cues (glowing eggs, countdown beacons) become motivational magnets [R12] | A (animal), B (human) | Cues must pay off in real sensory delight. Bait that creates wanting without liking produces resentment and dislikes |
| **Variable-ratio reinforcement** (a reward after an unpredictable number of actions) is the most extinction-resistant schedule; abruptly removing rewards causes a burst of effort, then quitting [R41] | A | RNG, rare spawns and steals work. Never remove a reward source without replacing it |
| **Tolerance (opponent process).** Repeated intense highs recruit a stronger, longer counter-reaction, so the same stimulus feels like less [R13] | B as theory; inference for games | Escalating giveaways ("admin abuse" loot floods) raise expectations until normal play feels like a loss. Rotate *kinds* of novelty instead of inflating amounts |

Context for that last row: across 28 games that crossed 1M peak CCU, the median game lost **90.9%** of its best monthly average by Sept 2026 (ch. 07) [R2]. Tolerance is one plausible contributor, alongside economy inflation, exploits and thin endgames.

## 3. Memory and coming back

| Finding | Grade | Design rule |
|---|---|---|
| **Curiosity** improves memory for the answer *and* for unrelated things seen during the curious state, at delays of 1–3 weeks (PACE framework) [R15] | B | Mysteries, lore drops, a visible locked zone, "what's behind that door". Anomaly games built fandoms this way |
| **Zeigarnik effect** (unfinished tasks are remembered better): a 2025 meta-analysis of 38 publications found **no general memory advantage** [R16] | A | Don't rely on players remembering an unfinished quest after they close Roblox |
| **Ovsiankina effect** (people resume interrupted tasks): ~67% resume when given a clear opportunity, across 21 publications [R16] | A | On join, show a one-tap resume card: "Shift 4: 2/3 done, Resume", "Relic 88% grown, Inspect" |
| **Near-misses** feel aversive but recruit win-related brain regions and raise the urge to continue, most when the player has control [R14] | A (gambling) | Use them only in skill (missed the ledge by 0.2 studs, sealed the door 0.3 s late). Never fake near-misses on paid random items |

## 4. Arousal and relief

| Finding | Grade | Design rule |
|---|---|---|
| **Relief is rewarding.** The end of an aversive state triggers dopamine release in the nucleus accumbens [R18] | B | Build threat → safety moments: the tsunami misses you, the door seals, the raid fails |
| **Excitation transfer.** Leftover arousal from a scare amplifies whatever emotion comes next [R19] | B | Put the reward right after the escape. Tight 20–90 s threat → safety loops drive the biggest survival hits |
| **Flow and arousal.** Engagement peaks at intermediate arousal: too little is boredom, too much flips people into distraction and exit [R27] | C (theory review) | Oscillate 30–90 s of escalating challenge with 20–40 s of safe-zone upgrading and banter. Scale difficulty to skill |
| **Musical anticipation.** Dopamine release in the caudate during build-up and in the nucleus accumbens at the peak (small PET studies) [R17] | B | Rising pitch through a combo, a countdown or a crate opening; resolve on the payoff with a warm chord and a haptic pulse (`FeelController`, ch. 08) |

## 5. Ownership and money

| Finding | Grade | Design rule |
|---|---|---|
| **Loss aversion:** losses weigh roughly twice as much as equal gains (magnitude debated) | A/B | Make losses *recoverable and social* (a rival raided your vault → revenge), never *punitive* (a 30-day streak wiped for one missed day; all gear reset on death). A Dec 2026 kill-progression PvP game that resets all gear on death drew players but sat at a ~46% like ratio [SNAPSHOT] |
| **Endowment:** owning an item raises the brain's response to losing it; frequent trading dampens this [R23] | B | Personal spaces resist churn; liquid trading hubs stay active |
| **IKEA effect:** effort raises an item's value, but only when the build is completed [R22] | A/B | Persistent, completable bases and collections anchor D8–28. Never destroy finished builds |
| **Sunk cost** is robust across species | A | Invested hours raise the cost of quitting. A game making ~$131k/month credits its build mode with more play days [S14] |
| **Payment coupling:** prepaid or digital money feels less painful to spend than cash [R42] | B | Robux suits 49–499 R$ impulse items. Local-currency subscriptions get real-money scrutiny: sell them as clear, all-inclusive value |

## 6. Other players

| Finding | Grade | Design rule |
|---|---|---|
| Peers watching amplify reward-region activity in adolescents [R24] | B | Small servers (6–8), visible status, spectators, kill cams |
| Seeing "likes" from peers activates reward circuitry in adolescents [R43] | B | Server-wide rare-drop announcements, trophies, leaderboards, cosmetics: status without power |
| Cooperative tasks produce inter-brain synchrony; shared threat strengthens it [R44] | B/C | Asymmetric co-op roles, scheduled co-op raids and live events |
| Multiplayer games work as "third places", and loneliness is widespread [R45] | context | Friend bonuses, hangout spaces, private servers |

## 7. The quality of motivation

| Finding | Grade | Design rule |
|---|---|---|
| Anticipating a choice is itself rewarding [R21] | B | 2–3 meaningful choices (route, class, upgrade) by minute 3 |
| **Undermining effect:** paying people for an intrinsically interesting task reduced their later free-choice engagement and related brain activity [R20] | B (contested in the wider literature) | Don't bribe players for the fun part. Reward mastery with status and expression, not just currency |
| Players identify 35 predatory monetization techniques as unfair: paywalled quality of life, currency confusion, pay-to-win, artificial scarcity, value degradation (1,104 players) [R29] | B | Avoid every one. They cost likes, and likes cost reach |

## Design rules that fall out

1. First action within 15 s, first reward within 15–45 s, first *visible* transformation within 2 minutes.
2. Vary reward size; make some rewards better than expected.
3. Never a dead stretch in the first session.
4. One active cue at a time; prompts in the world, not in panels.
5. Rotate novelty (mechanics, modes, lore, prestige) instead of inflating payouts.
6. Resume cards on join; offline progress for D2–7.
7. Recoverable, social losses only; streaks with a grace day.
8. Completed builds are permanent.
9. Threat → relief → reward, in 20–90 s loops.
10. Status and expression for skill; nothing that buys power.

## The line you don't cross (it's also strategy)

- **No reward-for-watching feeds** (ch. 02). **Show odds on every paid random item** (ch. 09).
- **Playtime past 60 min/day earns no ranking credit,** so compulsion beyond that is pure risk.
- **No pay-to-win.** Unhappy spenders never spend again, and the community turns [S13][S14].
- Two gates before you ship any feature:
  - **The measurement test:** would this timer or walk still exist if nobody tracked playtime? If not, cut it.
  - **The approval test:** would it lower the like ratio? Games below ~70% likes appear to lose visibility, and breakout games usually sit above ~88% [VERIFY: third-party observation]. Keep top milestones earnable through free play.

**Design target: "I want to come back" beats "I can't stop."** Anticipation, mastery, collection, mystery and friends give durable D28. Compulsion gives a spike, a ban risk and a bad reputation.
