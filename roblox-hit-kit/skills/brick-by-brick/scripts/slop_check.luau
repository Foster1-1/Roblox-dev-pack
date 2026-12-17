--[[ SLOP CHECK: measures the things that make a place look AI-made.
How to run: Studio MCP execute_luau, datamodel_type = Edit. Paste this whole file.
Set PALETTE to the style sheet's hex colors first. It changes nothing in the place. ]]
local PALETTE: { string } = {} -- e.g. { "#B5713A", "#E8B878" }
local MAX_PER_ISSUE = 6

local issues = {}
local function flag(points: number, title: string, fix: string, examples: { string }?)
	local ex = ""
	if examples and #examples > 0 then
		ex = " e.g. " .. table.concat(examples, ", ", 1, math.min(#examples, MAX_PER_ISSUE))
	end
	table.insert(issues, { points = points, text = string.format("[-%d] %s%s\n      FIX: %s", points, title, ex, fix) })
end
local function rgb(c: Color3): (number, number, number)
	return math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5)
end
local function pct(a: number, b: number): number
	return if b > 0 then math.floor(100 * a / b + 0.5) else 0
end

-- 1. WORLD ------------------------------------------------------------------
local parts, plastic, grey, neon, bricks, loose, meshes, rainbow, offPalette = 0, 0, 0, 0, 0, 0, 0, 0, 0
local exGrey, exLoose, exOff, colors, nColors = {}, {}, {}, {}, 0
local pal = {}
for _, hex in PALETTE do
	table.insert(pal, Color3.fromHex(hex))
end
for _, d in workspace:GetDescendants() do
	if d:IsA("BasePart") and not d:IsA("Terrain") and d.Transparency < 0.95 then
		local model = d:FindFirstAncestorWhichIsA("Model")
		if not (model and model:FindFirstChildWhichIsA("Humanoid")) then
			parts += 1
			local textured = d:IsA("MeshPart")
			if textured then meshes += 1 end
			if d.Material == Enum.Material.Plastic then plastic += 1 end
			if d.Material == Enum.Material.Neon then neon += 1 end
			local r, g, b = rgb(d.Color)
			if not textured then
				if r == 163 and g == 162 and b == 165 then
					grey += 1
					table.insert(exGrey, d:GetFullName())
				end
				if d.ClassName == "Part" and math.min(d.Size.X, d.Size.Y, d.Size.Z) > 2 then bricks += 1 end
				local key = string.format("%d-%d-%d", r // 16, g // 16, b // 16)
				if not colors[key] then
					colors[key] = true
					nColors += 1
				end
				local _, s, v = d.Color:ToHSV()
				if s > 0.85 and v > 0.85 then rainbow += 1 end
				if #pal > 0 then
					local best = math.huge
					for _, p in pal do
						best = math.min(best, (p.R - d.Color.R) ^ 2 + (p.G - d.Color.G) ^ 2 + (p.B - d.Color.B) ^ 2)
					end
					if best > 0.05 then
						offPalette += 1
						table.insert(exOff, d.Name)
					end
				end
			end
			if not d.Anchored and #d:GetConnectedParts() <= 1 then
				loose += 1
				table.insert(exLoose, d.Name)
			end
		end
	end
end
if parts > 0 then
	if grey > 0 then flag(8, grey .. " parts still in the default grey", "Give each a style-sheet color.", exGrey) end
	if pct(plastic, parts) > 10 then flag(8, pct(plastic, parts) .. "% of parts use default Plastic", "Use SmoothPlastic, or a kit mesh.") end
	if pct(bricks, parts) > 40 then flag(12, pct(bricks, parts) .. "% of the world is bare boxes", "Replace with kit meshes: the biggest single cause of the cheap look.") end
	if pct(neon, parts) > 5 then flag(6, pct(neon, parts) .. "% Neon", "Keep Neon for the one thing the player must look at.") end
	if pct(rainbow, parts) > 15 then flag(8, pct(rainbow, parts) .. "% of parts at full saturation", "Only the accent color may be this loud.") end
	if nColors > 24 then flag(8, nColors .. " different colors on parts", "Cut to the style sheet's 8.") end
	if offPalette > 0 and pct(offPalette, parts) > 5 then flag(8, offPalette .. " parts off the palette", "Recolor them.", exOff) end
	if loose > 0 then flag(3, loose .. " single unanchored parts", "Anchor scenery, or remove leftovers.", exLoose) end
end

-- 2. LIGHT --------------------------------------------------------------------
local L = game:GetService("Lighting")
local missing = {}
for _, class in { "Atmosphere", "Sky", "ColorCorrectionEffect", "BloomEffect" } do
	if not L:FindFirstChildWhichIsA(class) then table.insert(missing, class) end
end
if #missing > 0 then flag(3 * #missing, "Lighting has no " .. table.concat(missing, ", "), "Apply the style sheet's light recipe.") end
if L.EnvironmentDiffuseScale == 0 and L.EnvironmentSpecularScale == 0 then flag(5, "Environment light scales are 0, so surfaces look flat", "Try Diffuse 0.5, Specular 0.5, and lower Ambient to match.") end
if math.abs(L.ClockTime - 14) < 0.06 or math.abs(L.ClockTime - 14.5) < 0.01 then flag(4, "Sun still at the default time of day", "Pick a time with long shadows (about 8-9.5 or 16-17.5).") end

-- 3. SCREEN UI ----------------------------------------------------------------
local fonts, nFonts, emoji, square, tiny, wordy, startHud = {}, 0, {}, {}, {}, {}, 0
local defaultFont = false
for _, gui in game:GetService("StarterGui"):GetDescendants() do
	if gui:IsA("TextLabel") or gui:IsA("TextButton") then
		local fam = gui.FontFace.Family:match("([^/]+)%.json$") or gui.FontFace.Family
		if not fonts[fam] then
			fonts[fam] = true
			nFonts += 1
		end
		if fam == "SourceSansPro" or fam == "LegacyArial" or fam == "Arimo" then defaultFont = true end
		for _, cp in utf8.codes(gui.Text) do
			if cp >= 0x1F300 or (cp >= 0x2600 and cp <= 0x27BF) then
				table.insert(emoji, gui.Name)
				break
			end
		end
		local _, words = gui.Text:gsub("%S+", "")
		if words > 10 then table.insert(wordy, gui.Name) end
	end
	if gui:IsA("GuiButton") then
		if not gui:FindFirstChildWhichIsA("UICorner") and not (gui:IsA("ImageButton") and gui.Image ~= "") then table.insert(square, gui.Name) end
		if gui.Size.X.Scale == 0 and math.min(gui.Size.X.Offset, gui.Size.Y.Offset) < 44 then table.insert(tiny, gui.Name) end
	end
	if gui:IsA("GuiObject") and gui.Parent and gui.Parent:IsA("ScreenGui") and gui.Visible and gui.Parent.Enabled then startHud += 1 end
end
if #emoji > 0 then flag(8, #emoji .. " labels use emoji as icons", "Draw real icons in Figma, one style.", emoji) end
if defaultFont then flag(6, "A default font is still in use", "Use the style sheet's font pair.") end
if nFonts > 2 then flag(4, nFonts .. " fonts", "Two at most: one for titles, one for everything else.") end
if #square > 0 then flag(5, #square .. " bare rectangle buttons", "Rebuild from the UI kit's button.", square) end
if #tiny > 0 then flag(5, #tiny .. " buttons under 44 px", "Make them thumb-sized.", tiny) end
if #wordy > 0 then flag(4, #wordy .. " labels longer than 10 words", "Cut, or show it in the world instead.", wordy) end
if startHud > 5 then flag(6, startHud .. " HUD groups visible on spawn", "Keep 3. Reveal the rest when the player needs it.") end

-- 4. SOUND --------------------------------------------------------------------
local sounds, ids, nIds = 0, {}, 0
for _, s in { workspace, game:GetService("ReplicatedStorage"), game:GetService("SoundService"), game:GetService("StarterGui"), game:GetService("StarterPlayer") } do
	for _, d in s:GetDescendants() do
		if d:IsA("Sound") then
			sounds += 1
			if not ids[d.SoundId] then
				ids[d.SoundId] = true
				nIds += 1
			end
		end
	end
end
if nIds < 12 then flag(10, "Only " .. nIds .. " different sounds", "A finished action has 2-3 layered sounds. Aim for 25+ before launch. (Sounds made only in code are not counted.)") end

-- 5. CODE ---------------------------------------------------------------------
local trusting, oldCalls = {}, {}
for _, s in { game:GetService("ServerScriptService"), game:GetService("ReplicatedStorage"), game:GetService("StarterPlayer") } do
	for _, d in s:GetDescendants() do
		if d:IsA("LuaSourceContainer") then
			local ok, src = pcall(function() return (d :: any).Source end)
			if ok and type(src) == "string" then
				if src:find("OnServerEvent") and not (src:find("typeof") or src:find("type%(")) then table.insert(trusting, d.Name) end
				if src:find("[^%w_.]wait%(") or src:find("[^%w_.]spawn%(") then table.insert(oldCalls, d.Name) end
			end
		end
	end
end
if #trusting > 0 then flag(10, #trusting .. " server scripts never check what the client sends", "Validate type, range, distance and cooldown.", trusting) end
if #oldCalls > 0 then flag(2, "Old wait()/spawn() calls", "Use task.wait / task.spawn.", oldCalls) end

-- REPORT ----------------------------------------------------------------------
table.sort(issues, function(a, b) return a.points > b.points end)
local lost, lines = 0, {}
for _, i in issues do
	lost += i.points
	table.insert(lines, i.text)
end
local score = math.max(0, 100 - lost)
local head = string.format("SLOP CHECK: %d/100 (pass = 85). %d visible parts, %d%% meshes, %d sounds. This catches the obvious tells; it cannot see ugly, so the picture gates still apply.", score, parts, pct(meshes, parts), sounds)
return head .. "\n" .. table.concat(lines, "\n")
