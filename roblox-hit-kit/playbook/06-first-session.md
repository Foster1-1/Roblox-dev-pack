# 06 · The first session and the core loop

The first 180 seconds decide two of the four "most important" ranking signals (ch. 03). This chapter is the spec.

## Core loop first

Write the loop as **"players do X to get Y to unlock Z"** in under two sentences [S6]. Prototype only that, in grey boxes. One breakout began as a physics toy (a part chasing the player) that was fun before any UI existed [S1]. **If the grey box isn't fun, art won't save it.**

## The loop, mapped to the signals

```
[CUE]             thumbnail/title promise               → play-through rate
[ACTION ≤ 15 s]   first interaction with instant juice  → bounce < 60 s
[VARIABLE REWARD] drop/steal/roll/KO of uncertain size  → bounce 61–180 s
[INVESTMENT]      reward is kept: base, pet, level      → playtime
[OPEN LOOP]       next goal visible and nearly reached  → playtime
[EXTERNAL STAKE]  timer, event, theft risk, friends     → play days D1 / D2–7
[SOCIAL]          invite/co-op bonus, raid with friends → co-play days
[ESCALATION]      new zone/tier/event every 1–2 weeks   → play days D8–28
[SPEND]           shortcut, protection, expression      → spend days, Robux
```

## The 0–180 second spec

| Window | The player is… | Rules | Fatal mistakes | Why (ch. 05) |
|---|---|---|---|---|
| **0–5 s** (the skip cliff) | Spawned facing the live fantasy (the threat, the object, the opponent) in motion | Stream the spawn area first. No daily-reward, update-log, code or shop pop-ups. Camera aimed at the action. The thumbnail's promise is visible (e.g., the tsunami already rolling toward spawn [S4]) | A "Play" splash screen, a forced avatar menu, spawning facing a wall | Abandonment happens in seconds |
| **5–15 s** (first action) | Doing one physical action: stamp, pull, grab, throw, dodge, hit | **One** active cue on screen, placed in the world (glow, beam, arrow). Local feedback (sound + motion + haptic) within ~2 frames, before the server answers | Paragraphs of NPC dialogue, text panels beside the target, more than two forced tutorial pop-ups | Working-memory limit; ~100 ms agency window |
| **15–45 s** (first micro-loop) | Completing a loop with a build-up and a crisp payoff | No dead walking. A timed hint only after 10–15 s of idling. Resolve the loop with a rising sound and a visible payout | A 30-second empty walk that pads playtime and kills momentum | Average reward rate sets vigor; ~40 s attention rhythm |
| **45–120 s** (first win) | Finishing core loop #1 and seeing a **visible** transformation: new tool, bigger character, unlocked zone, follower | Cheap first upgrade. The reward changes the world or the avatar, not just a HUD number. Overdeliver once ("better than expected") | Pitching a starter pack before the first win; a reward that's only a number | Reward prediction error; liking, not just wanting |
| **120–180 s** (second gate) | Seeing the next short goal **and** a longer mystery; making a first real choice | Offer 2–3 meaningful choices (route, class, upgrade). Tease a locked zone or a secret. The starter pack may appear now, once | A flat dead end after loop one that makes the game feel "done" | Choice is rewarding; curiosity |
| **3–18 min** (macro rhythm) | Alternating 30–90 s of rising challenge with 20–40 s of safe upgrading and banter | Modular 3–5 minute runs, rounds or shifts. Bank progress cleanly so finished work is never lost | An endless flat treadmill; unrecoverable wipes | Arousal oscillation; IKEA effect |
| **End of session** | Leaving with an open loop | "Hatches in 3 h", "5/12 found", tomorrow's reward visible | Nothing pending | Resumption |
| **D2–7** | Returning for days 2, 5, 12 | Offline progress, restocks, a one-tap resume card on join, 3 random daily challenges from a pool of 10, a streak with a grace day, a weekend event [S5] | Hard streak wipes; content cleared in two hours | Ovsiankina resumption |
| **D8–28** | Coming back for something new and for friends | Weekly or bi-weekly updates, seasons, a battle pass, clans, co-op goals, live events | Solo-only loops; a world untouched for 2+ weeks | Tolerance; social bonds |

Rule of thumb: D1 is decided by the first session, D7 by progression and habits, D28 by social bonds and live ops.

## The latency budget

Players feel an action as *theirs* when the response lands within roughly 100 ms; touch and mouse latency is noticeable well below that [R48]. A server round trip of 70–140 ms plus a frame or two blows that budget.

- **Every core tap, swing, stamp or pickup plays its sound, motion and haptic on the client immediately**: within 2 frames (33 ms at 60 FPS, 67 ms at 30 FPS).
- **The server stays authoritative.** The client predicts the *feel*; the server decides the *outcome* (damage, currency, loot) and reconciles. If the server rejects the action, play a small "denied" correction.
- `FeelController.luau` in the template does exactly this (ch. 08).

## Testing the first minute

- **Stopwatch test:** join on an alt account with a timer. Not fun by 30 s = fail [S15].
- **Silent playtest:** hand a phone to someone (a younger sibling is ideal), say nothing, and write down every hesitation as a bug [S6][S12].
- **"Toddler steps":** highlight, point to or physically guide players to the first object [S11].
- **Fake tutorial match:** if you need a tutorial, make it playable, e.g. drop new players into a match against bots [S6].
- **Ghost playtesting once live:** join public servers quietly and watch where real newcomers lose interest [S5].
- **Instrument it:** an onboarding funnel with one step per window above (ch. 08). Fix any step that loses more than ~15% of players.

## Retention systems to plan before launch

- **D1:** a daily reward (shown as "while you were away", not a calendar), a streak with a grace day, a spin wheel with a cooldown, 3 random daily challenges from a pool of 10 reset every 24 h, timers that finish after logout [S5].
- **D2–7:** a weekly event, a leaderboard reset, and **the week-2 update planned before launch** [S5].
- **D8–28:** content every 1–2 weeks, a collection index tied to events, prestige/rebirth, a battle pass, clans.
- **Investment:** a base to build in peace, named pets or vehicles, customization [S14].
- **Co-play:** a bonus for playing with friends, a big invite button, co-op objectives, private-server perks [S5].

## Surviving low player counts

Most new games launch at 20–150 CCU. Design for it:

- **Small servers** (6–8 players) fill fast and turn anonymous rivals into personal grudges.
- **Bots** fill empty slots so a match starts instantly; a solo or PvE mode gives a reason to stay when servers are quiet. In the Dec 2026 ragdoll-fighting wave, several winners had PvE content (a career mode, smart NPC fighters, a boss campaign) [SNAPSHOT].

## Juice and feel

- **Every action gets sound + shake + number popup** [S6]. Replace every default Roblox sound; sound is half the feel.
- **Springs, not linear tweens:** overshoot ~10%, settle in ~0.3 s. Nothing that moves stops dead.
- **Two or three sound layers per action** (a low body, a bright click, a tail), pitch varied ±6% each time.
- Lock the art style from a reference image before building assets. Build UI as a **kit** (one style, reusable components), not button by button.
- The `brick-by-brick` skill has the full feel and anti-slop checklist.
