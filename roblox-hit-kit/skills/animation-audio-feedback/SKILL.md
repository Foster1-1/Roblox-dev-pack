---
name: animation-audio-feedback
description: Improve Roblox feel through animation, audio (the Audio API), haptics (HapticEffect), VFX, reward juice, movement feel, combat feedback, UI transitions, emotes, and satisfying loop feedback without hurting mobile performance.
---

# Roblox animation, audio and feedback

## Goal

Every core action feels satisfying and is understood instantly, on the player's own screen, before the server answers.

Reference implementation: `../../templates/roblox-project/src/client/Controllers/FeelController.luau`. Starting numbers: `../brick-by-brick/references/feel.md`. Background: playbook ch. 05–06, 08.

## The latency rule

Players feel an action as theirs when the response lands within ~100 ms. A server round trip (70–140 ms) plus a frame blows that. So:

- **Client-predicted feedback:** the wind-up animation, sound, haptic and UI punch play on the client in the same frame as the input.
- **Server-confirmed outcome:** the impact, damage number, reward and hit-stop play when the server confirms (or play predicted and quietly correct on rejection).

## The feedback stack

- **Animation:** anticipation, impact, recovery. Springs, not linear tweens: ~10% overshoot, settle in ~0.3 s.
- **Sound:** 2–3 layers per action (a low body, a bright click, a tail), pitch varied ±6%. A distinct sound for success, danger, rarity, progression, failure, purchase, unlock. Replace every default sound.
- **Rising pitch for streaks and build-ups:** one semitone (×1.0595) per step through a combo, a countdown or a crate opening; resolve on the payoff. Anticipation and resolution both register as reward (playbook ch. 05).
- **Haptics:** short decaying waveforms on hits, a ramp on payoffs. Respect a "vibration off" setting.
- **VFX:** particles, highlights, trails, popups, camera-safe effects; one loud accent, the rest calm.
- **UI:** counters tick up, bars fill, buttons press, reward deltas appear.
- **World response:** objects change, enemies react, collectibles burst.
- **Threat → relief:** put the reward right after the escape; leftover arousal amplifies it.

## The APIs (checked Dec 2026)

- **Audio API graph:** `AudioPlayer` → `Wire` → `AudioPitchShifter` (`Pitch`) → `Wire` → `AudioCompressor` → `Wire` → `AudioDeviceOutput`. Set sounds with **`AudioPlayer.Asset`**; `AssetId` is deprecated. `AudioPlayer:Play()` / `:Stop()`, `TimePosition`.
- **Haptics:** `HapticEffect` with `Type = Enum.HapticEffectType.Custom`, `SetWaveformKeys({ FloatCurveKey.new(timeMs, intensity0to1, interpolation) })`, `Play()` / `Stop()`. Key times are **milliseconds**, values **0–1**. The docs' samples parent the effect to `Workspace`. Buttons: `GuiButton.PressHapticEffect`, `HoverHapticEffect`.
- Look up any other API before using it; names change.

## Rules

- Feedback clarifies state; it never hides it.
- First-session effects readable and quick.
- Budget particles, transparency, lights and looping sounds for mobile (`performance-optimization`).
- Rare rewards feel distinct without long animations; long payoff sequences become skippable only after the player has seen them several times.
- Each verb has a tactile signature that works with the sound off and with the picture off.

## Workflow

1. Search scripts and assets for animation, sound, reward and effect hooks.
2. Inspect instances (`search_game_tree`, `inspect_instance`).
3. `search_asset` for audio/visual assets before generating; `generate_animation` when nothing fits.
4. Patch trigger code (or set up instances with `execute_luau` in Edit mode).
5. Playtest and capture with `screen_capture`; record 10 s for feel reviews (pictures lie about feel).
6. Check `get_console_output`.

## Output

- Feedback moments (per action: predicted vs confirmed).
- Asset or effect choices.
- Trigger ownership (client controller vs server event).
- Mobile performance risks.
- Verification notes.

## Next

Confirm the juice doesn't hurt frame rate with `performance-optimization` and `mobile-playtest`.
