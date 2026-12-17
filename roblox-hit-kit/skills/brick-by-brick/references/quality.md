# Quality: how a brick is scored

## The critic

The builder never scores its own work. Give the critic only the side-by-side picture (`scripts/side_by_side.py`) or a short clip, and this prompt. Best critic: a model from a different vendor, pasted in by the owner. Do not tell it who made what.

> You are the art director of a top Roblox studio and you are hard to please. Left is a candidate, right is a shipped game we want to match in finish, not in style. Judge only the left. Score each from 0 to 10, where 5 is a typical hobby game, 8 would not look out of place on Roblox's front page, 10 is the best you have seen: (1) instant read: what is it, where do I look? (2) shape: interesting silhouettes and mixed sizes (3) color: limited, deliberate, one accent (4) light and depth (5) finish: edges, surfaces, spacing, nothing accidental (6) consistency: one hand made all of it. For each score under 8, point at the exact spot and give one change that fixes it. Then answer: would a 14-year-old call this AI-made, and what single thing gives it away?

Skip axes a brick does not touch. Pass = 8+ on every axis that counts. Ask for the change, make it, send again. Three rounds.

For feel (bricks 1, 2, 9), pictures lie. Record 10 seconds and ask: does each action have a wind-up, a hit and a follow-through? Does the world react? Could I tell what happened with the sound off? With the picture off?

## Gates by kind of work

| Kind | Must also be true |
|---|---|
| Prop | Recognizable as a black shape. Passed `prop_finish.py` with no problems. Triangles: the hero prop ~5,000 in all, kit piece 800, small clutter 300. Only style-sheet colors |
| World | Squint and you still see where to go. Big, medium and small shapes in every view. No bare boxes. Ground, middle and sky all have something |
| UI | Readable at arm's length on a phone. Thumb-sized. Same corner, stroke and gap everywhere. No emoji |
| Feel | Wind-up, hit, follow-through. Two or more sound layers. Camera answers. Nothing stops dead |
| Code | Two players, a laggy network, a player leaving mid-action, a cheater sending nonsense: none of them breaks it |

## The slop list: what gives it away, and the fix

Read before any visual brick. Most "AI-looking" verdicts are three or four of these at once.

1. **Boxes pretending to be buildings.** Kit meshes with beveled edges.
2. **Flat single-color surfaces.** The gradient in `prop_finish.py`: lighter and warmer on top, darker and cooler below.
3. **Every color at full volume.** Seven calm colors, one loud.
4. **Every prop from a different planet** (one realistic, one cartoon, one blocky store model). One finishing script for all. Delete the odd one rather than defend it.
5. **Default noon light.** Low sun, colored shadow, haze.
6. **Everything the same size, evenly spaced, perfectly straight.** Clusters of three, gaps, tilts.
7. **Empty floor.** Edges, trim, wear, a rope, a puddle. Detail gathers where things meet.
8. **Emoji icons, purple gradients, six panels on spawn.** Only what `feel.md` allows on screen, drawn icons.
9. **No sound**, or one click sound for everything.
10. **Things that appear, vanish and stop instantly.** Springs.
11. **Generic words** ("Welcome, adventurer!", "Epic Loot"). The owner writes the jokes.
12. **Twenty shallow features.** Cut to the one verb.
13. **AI thumbnail**: glossy, extra fingers, nonsense text. Real screenshot, painted over.

## Ledger line

```
06 | done | Hero prop | critic 8/9/8/8/8/9 (outside model, round 2) | slop n/a | owner: "yes, chunkier handles" | commit 3f2a1
```

Never write a score that no one gave. `untested` is an honest entry.
