# Feel: starting numbers

Judgment calls to start from, then tune by playing. All of them go in the Config module. The `FeelController` template module (`templates/roblox-project/src/client/Controllers/`) implements the sound, pitch, haptic and UI-punch parts.

## The verb

Every core action has three beats and answers within two frames (playbook ch. 06).

| Beat | Length | What happens |
|---|---|---|
| Wind-up | 0.08–0.25 s | Anticipation: a pull-back, a crouch, a rising sound. Short enough that the player never waits |
| Hit | 1–3 frames | The contact: sound transient, screen shake, a tiny freeze (0.03–0.08 s) on big hits, a number popup |
| Follow-through | 0.2–0.5 s | The world reacts: knockback, debris, a spring settling, a tail sound |

- The tool or weapon follows the finger or mouse with no lag; only the world reacts with springs.
- A **tactile signature** per verb: a ratchet click every 30° with rising pitch, a squash of 8% per tap, sparks only while the finger is down. Players should be able to tell what happened with the sound off, and with the picture off.
- Repeated successes climb a scale (one note higher each time; the `FeelController` pitch step). Five successes in a row = five notes of one chord. A perfect result adds a sparkle; a bad one adds a wince.

## The big moment

Every loop ends in a payoff sequence (a launch, a finisher, a crate opening, a round result). The beat structure that works:

| Beat | Time | What happens |
|---|---|---|
| Commit | 0.3 s | The button sinks, everything else goes quiet |
| Build-up | 2–3 s | Rising sound, hints of what's coming (a wobble, a glow), the camera opens slightly |
| The breath | ~1 s | Sound drops out, time slows to ~60% |
| Payoff | 2–5 s | The result, big. Music swells on success |
| Decision (optional) | ~3 s | Time at ~30%, two big buttons; no answer = the safe choice |
| Landing | 2–3 s | A heavy sound, a 0.08 s freeze, pieces, then one late silly sound |

Never show the result early: the wobble hints, it doesn't tell. Make it skippable only after the player has seen it several times.

The result card lands like a stamp: a 2 s slow-motion replay, one line of blame or praise, the grade thumps in, counters spin.

## Pressure and loss

- **A clock:** silent until the last 10 seconds, then one soft tick a second. At zero, a sigh and the bonus tag drops off. No alarm: late is a choice too.
- **A streak lost:** music cuts for half a second, the counter falls and bounces on the floor. Then the joke. Sting first, laugh second.
- **A pickup:** three items dropped with three different thuds; the one you pick jumps to where it belongs.
- **A server-wide event:** light shifts color over 2 seconds, then the siren. The objective stays visible the whole time, so nobody needs a timer.

## Motion

Springs beat linear tweens: overshoot about 10%, settle in 0.3 s. Nothing that moves stops dead. Cancel a running tween before starting a new one on the same object.

## Sound

Every action is 2–3 layers: a low body, a bright click, a tail. Vary pitch ±6% (0.94–1.06) each time. Music under effects. Silence is a sound: it's what makes the breath work. Replace every default Roblox sound.

## Haptics

Short, decaying waveforms: a sharp start (0.6–0.8) falling to 0 within ~60 ms for small hits; a ramp to 1.0 over ~40 ms then down over ~70 ms for payoffs. Times are in milliseconds, values 0–1 (`HapticEffect`, playbook ch. 08). Respect a "vibration off" setting.

## Light recipe

Start: `LightingStyle` Realistic, `ClockTime` 8.5 or 17, environment diffuse and specular scale 0.5, a warm sun, cool shadows through `OutdoorAmbient`, `Atmosphere` density ~0.28 with a color near the sky's horizon, `ColorCorrection` contrast +0.08 and saturation +0.08, low `Bloom`. Then judge by picture at the lowest and highest graphics levels.

Make the space the player starts in slightly cooler and darker than where the action is, so the eye is pulled toward it.

## Shape rules

Toy-like and chunky: handles, bolts, wheels and buttons 1.3–1.5× real size, so they read on a phone. Every edge beveled. Three sizes in each view: one big shape, a few medium, some small. Nothing perfectly straight: 2–5° of tilt on signs, drums and planks.

## UI

At most four things on screen while playing. Titles in one bold font, everything else in one clean font. Press: shrink to 0.92 in 0.06 s, spring back. Numbers count up, never jump. Panels arrive from where they were tapped, in 0.2 s. Menus can be objects in the world the player walks up to, with a phone-style button that opens the same ones from anywhere.
