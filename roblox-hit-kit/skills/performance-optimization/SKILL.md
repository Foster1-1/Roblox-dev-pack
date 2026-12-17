---
name: performance-optimization
description: Analyze and optimize Roblox scene and script performance. Use for mobile frame rate, memory and out-of-memory crashes, instance count, draw calls and triangles, physics, particles, lighting, asset budgets, streaming, and memory leaks.
---

# Roblox performance optimization

## Goal

Keep the game smooth on cheap phones. A crash or stall in the first minute counts as a first-play bounce, one of the top ranking signals. Favor measured fixes over visual guesses.

Budgets and checklist: playbook ch. 08 (`../../playbook/08-engineering.md`).

## Budgets to hold

- **Frame:** 16.7 ms (60 FPS) on the lowest target device.
- **Memory:** developers report only ~800 MB available to Roblox on 2 GB phones before an out-of-memory crash. Treat that as the ceiling for the first area.
- **Rendering:** check Roblox's current performance docs for draw-call and triangle guidance (figures of < 1,000 draw calls and < 1M triangles are commonly cited). Read the render stats in Studio's performance overlay.

## Measure first

1. `get_studio_state` to confirm the DataModel.
2. `search_game_tree` and `inspect_instance` to find heavy hierarchies.
3. `execute_luau` for counts and audits, for example:

```lua
-- Edit or Server DataModel: count what usually costs the most
local parts, meshes, unanchored, emitters, lights, transparent = 0, 0, 0, 0, 0, 0
for _, d in workspace:GetDescendants() do
	if d:IsA("BasePart") then
		parts += 1
		if d:IsA("MeshPart") then meshes += 1 end
		if not d.Anchored then unanchored += 1 end
		if d.Transparency > 0 and d.Transparency < 1 then transparent += 1 end
	elseif d:IsA("ParticleEmitter") then
		emitters += 1
	elseif d:IsA("Light") then
		lights += 1
	end
end
return string.format("parts %d (meshes %d, unanchored %d, semi-transparent %d), emitters %d, lights %d",
	parts, meshes, unanchored, transparent, emitters, lights)
```

4. `screen_capture` before and after.
5. Playtest with `start_stop_play` and check `get_console_output`; watch memory over a 20-minute session for leaks.
6. If a scene-analysis or device-profiling tool is installed in the session, use it as well; don't assume one exists.

## Optimization targets

- Instance count and deeply nested hierarchies.
- Unanchored parts causing physics cost; decorative meshes with precise collision (use Box or Hull).
- Excessive constraints, `Touched` events or per-frame loops.
- Large textures, many unique materials, high-poly meshes (the `prop_finish.py` triangle budgets: hero prop ~5,000, kit piece 800, clutter 300).
- Particle emitters with high rate × lifetime.
- Dynamic lights, shadows (`CastShadow = false` on small or moving props), post-processing, semi-transparent overdraw (keep transparency 0 or 1).
- Scripts that connect events repeatedly or leave stale connections; tables that grow forever on long-running servers.
- Content that should stream: `StreamingEnabled`, sensible streaming radius, no `ModelStreamingMode.Atomic` on huge models; `PrimaryPart = HumanoidRootPart` on custom characters.
- UI: hidden ScreenGuis disabled, pooled elements, no per-frame layout.

## Mobile habits

- Make the first area visually strong but technically cheap.
- Fewer meaningful effects over many constant ones.
- Level-of-detail thinking for distant props.
- Test phone and tablet viewport sizes in the device emulator **and** on a real low-end phone.

## Report format

- Biggest performance risks.
- Evidence (counts, captures, console, memory over time).
- Fixes ranked by player impact (first-minute crashes first).
- Verification steps and trade-offs.

## Next

Confirm the gains on a device with `mobile-playtest`, and re-run `playtest-qa` to make sure nothing regressed.
