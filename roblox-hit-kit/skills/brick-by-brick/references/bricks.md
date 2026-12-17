# The bricks

In order, one per session. At 10–15 hours a week: a playable test after weekend 1 or 2, a public launch after about 8 weeks. The owner's job is in bold. Rename each brick to fit the game in `studio/game.md`; keep the order and the gates.

## Before anything: brick 0

**0. The workshop.** Done when Claude can press Play in Studio, build a cube in Blender, and commit to git.

- Scaffold the project with the `project-setup` skill (Rojo, Rokit, Wally, Selene, CLAUDE.md, the template modules).
- Studio: *Assistant › … › Manage MCP Servers › Enable Studio as MCP server*, then connect Claude Code. Look for the green connection indicator. Save the place once by hand so `save_place` works.
- Blender MCP connected if 3D is in scope. `pip install pillow` for `side_by_side.py`.
- Copy `game.template.md` and `content.template.md` into `studio/` and fill in the one sentence, the loop and the "never" list with the owner.
- Create `studio/ledger.md` listing all bricks as `todo`.
- **Owner (45 min):** 12 reference screenshots into `studio/refs/` from games people call beautiful: 3 worlds, 3 UIs, 3 vehicles or props, 3 thumbnails. Start the Roblox account steps (ID verification, 2-step verification): they take time.

## Part 1. Is it fun? Weekends 1–2. Grey boxes only. Ugly is correct.

**1. One verb, one payoff.** The single core action (hit, throw, fix, dodge, steal) and the moment it pays off, in grey boxes. Done when the verb alone feels good ten times in a row. **Owner (10 min): do it ten times, name the one thing that annoys you.**

**2. What can go wrong.** The verb's failure states and the consequence of each, readable with no text on screen. Done when the owner can say what happened and why without being told. **Owner (20 min): invent six more ways to fail. Funny beats realistic.**

**3. The pressure.** The clock, the opponent, the risk: whatever makes the verb a decision. One round of the full loop. Done when the owner has taken a risk on purpose and reacted out loud. **Owner (15 min): play 10 rounds, then tune the pressure numbers.**

**4. THE TEST. No building.** Five people who owe you nothing, on phones, you silent. Pass: at least three laugh or shout, and at least three start a second round without being asked. **Owner (1 evening).** Fail: one week to fix the loop, test again, then kill the idea. **No art before this passes.**

## Part 2. One perfect slice. Weekends 2–5. This is where slop dies.

One area, one hero object, launch quality. Nothing else until brick 11 passes.

**5. The style sheet.** Three directions, each one mood picture plus 8 colors. Start from `scripts/style.example.json`. Done when `studio/style.json` has the colors, fonts, light recipe and shape rules. **Owner (20 min): pick one, or mix two. The most important choice in the project.**

**6. The hero prop.** The thing on every thumbnail (a vehicle, a weapon, a creature, a machine). Three silhouettes, then one finished through `prop_finish.py` (see `example_crate.py`). **Owner (30 min to 4 h): pick; or model it yourself and Claude finishes it. Yours will have more character.**

**7. The kit.** Eight modular pieces for the first area (walls, floor trim, a landmark, props). Layout from `studio/content.md`. Each passes the prop gate alone, then all together. **Owner (15 min): walk it, point at the fakest-looking thing.**

**8. Light and the first area.** The light recipe from `feel.md`; the rest of the map as plain shapes. No new models. Before and after screenshots. **Owner (10 min): morning or sunset, from two screenshots.**

**9. The feel of the verb and the payoff.** The numbers in `feel.md`: wind-up, hit, follow-through, sound layers, camera, haptics (the `FeelController` template module). Expect three sessions; worth every one. **Owner (2 h): pick sounds from a shortlist; supply or approve one effect sprite sheet.**

**10. The HUD.** At most four things on screen while playing. Every later menu follows the rules in `studio/content.md`. Designed first (the `game-ux` skill's brief), built as a kit. **Owner (15 min): use it with your thumb on your own phone.**

**11. THE ODD-ONE-OUT TEST. No building.** One screenshot of the slice among five from popular games of the same kind. Ask ten people: "which one is made by AI?" Pass: three or fewer pick ours (pure guessing gives about two). **Owner (1 evening).** Fail: ask what gave it away, fix that one thing, repeat. This replaces everyone's opinion, including Claude's.

## Part 3. Ship it small. Weeks 5–8.

**12. Saving.** ProfileStore, session-locked, saves on leave and shutdown, survives a crash test (`datastore-persistence` skill). **Owner (10 min): try to break it.**

**13. The progression.** The upgrade or collection track and its first 20 items, all through the same finishing script. Run `pacing.py` after every number change. **Owner: choose the 20 items.**

**14. The first 25 rounds.** Something new arrives almost every round: a new tool, a new opponent type, a twist, a rank. A newcomer should meet a novelty every 1–3 minutes for the first half hour (playbook ch. 06).

**15. Characters and variety.** The recurring cast or opponent types, each with one rule nobody else has. **Owner: write every line they say.**

**16. Friends and the world.** The full map, co-op or rivalry, the server-wide event, the thing that progresses while the player is away. **Owner: play with one friend on a voice call and record it. That recording is your first clip.**

**17. Shop and upgrades.** The upgrade list and the Robux list from `studio/content.md`, regional pricing on, receipts that cannot pay twice, odds on anything random, `PolicyService` checks (`monetization-compliance` skill). **Owner: set prices; buy each one in test mode.**

**18. The phone pass.** The cheapest phone you can borrow: loads fast, no crash in 20 minutes, thumbs reach everything. Onboarding funnel events logged (`analytics-telemetry` skill).

**19. Icon, thumbnails, video.** Ten thumbnails tested in a grid beside ten rivals; 2–5 active for personalization; a real gameplay video, no voice (`launch-liveops` skill). **Owner leads: your editing beats Claude's here. If one thing is worth paying an artist for, it is the icon.**

**20. Launch to 16+.** Friday afternoon. About ten dollars of ads a day, no more. Fix something every day for two weeks.

Then the pivot rule (playbook ch. 11). No Home recommendations: stop, take the next shot. A few: one update aimed at the worst number. Climbing every day: part 4.

## Part 4. Only if the numbers climb

**21. Open it to under-16s.** 100 highly engaged players and the account steps (playbook ch. 02).
**22. Something new every week.** One mechanic, mode, character or zone, plus one new thumbnail. Games that stop updating lose most of their peak.
**23. Ownership.** Players' own space: paint, name sign, trophies. Prettier areas, starting with the one most players reach.
**24. Depth.** The second layer of the verb, weather or modifiers, the next ranks.

Each aimed at one number. Nothing else.
