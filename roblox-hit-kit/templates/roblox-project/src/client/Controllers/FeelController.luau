--!strict
-- FeelController: client-side feedback for the player's own actions, played in the same frame as
-- the input, before the server answers. Players feel an action as theirs when the response lands
-- within ~100 ms; a server round trip alone can take longer (playbook ch. 06).
-- The server still decides outcomes: call Payoff() when it confirms a big moment, Deny() when it
-- rejects an action.
--
-- One-time setup in Studio: add an AudioPlayer named "FeelSfx" to SoundService, set its Asset to a
-- short, crisp transient, and leave it unwired. This controller wires it through a pitch shifter
-- and a compressor to the device output.
--
-- APIs checked against create.roblox.com (Dec 2026): AudioPlayer.Asset (AssetId is deprecated),
-- Wire.SourceInstance/TargetInstance, AudioPitchShifter.Pitch, AudioCompressor, AudioDeviceOutput,
-- HapticEffect (Type Custom, SetWaveformKeys with FloatCurveKey times in ms and values 0..1; the
-- docs' samples parent effects to Workspace), GuiButton.PressHapticEffect.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local SoundService = game:GetService("SoundService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local Feel = Config.Feel

local FeelController = {}

local sfx: AudioPlayer? = nil
local pitchShifter: AudioPitchShifter? = nil
local tapHaptic: HapticEffect? = nil
local payoffHaptic: HapticEffect? = nil
local hapticsEnabled = true

-- Weak keys: a destroyed UIScale doesn't keep its last tween alive.
local activeTweens: { [Instance]: Tween } = setmetatable({}, { __mode = "k" }) :: any

local POP = TweenInfo.new(0.07, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
local SETTLE = TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

local function wire(source: Instance, target: Instance, parent: Instance)
	local w = Instance.new("Wire")
	w.SourceInstance = source
	w.TargetInstance = target
	w.Parent = parent
end

local function makeHaptic(name: string, points: { { number } }): HapticEffect
	local effect = Instance.new("HapticEffect")
	effect.Name = name
	effect.Type = Enum.HapticEffectType.Custom
	local keys: { FloatCurveKey } = {}
	for _, point in points do
		table.insert(keys, FloatCurveKey.new(point[1], point[2], Enum.KeyInterpolationMode.Linear))
	end
	effect:SetWaveformKeys(keys)
	effect.Parent = Workspace
	return effect
end

local function playSfx(pitch: number)
	local audio, shifter = sfx, pitchShifter
	if audio and shifter then
		-- The pitch range isn't documented; stay within one octave either way.
		shifter.Pitch = math.clamp(pitch, 0.5, 2)
		audio.TimePosition = 0
		audio:Play()
	end
end

function FeelController.Init()
	local found = SoundService:FindFirstChild("FeelSfx")
	if found and found:IsA("AudioPlayer") then
		local graph = Instance.new("Folder")
		graph.Name = "FeelGraph"
		graph.Parent = SoundService
		local shifter = Instance.new("AudioPitchShifter")
		shifter.Parent = graph
		local compressor = Instance.new("AudioCompressor")
		compressor.Parent = graph
		local output = Instance.new("AudioDeviceOutput")
		output.Parent = graph
		wire(found, shifter, graph)
		wire(shifter, compressor, graph)
		wire(compressor, output, graph)
		sfx = found
		pitchShifter = shifter
	else
		warn("[FeelController] add an AudioPlayer named FeelSfx to SoundService to enable feedback sounds")
	end
	tapHaptic = makeHaptic("FeelTap", Feel.TapWaveform)
	payoffHaptic = makeHaptic("FeelPayoff", Feel.PayoffWaveform)
end

function FeelController.SetHapticsEnabled(enabled: boolean)
	hapticsEnabled = enabled
end

function FeelController.Haptic(isPayoff: boolean)
	if not hapticsEnabled then
		return
	end
	local effect = if isPayoff then payoffHaptic else tapHaptic
	if effect then
		effect:Stop()
		effect:Play()
	end
end

-- Scale punch with a spring-like settle. Cancels any running punch on the same UIScale.
function FeelController.Punch(uiScale: UIScale, peak: number)
	local running = activeTweens[uiScale]
	if running then
		running:Cancel()
	end
	local pop = TweenService:Create(uiScale, POP, { Scale = peak })
	activeTweens[uiScale] = pop
	pop.Completed:Once(function(state: Enum.PlaybackState)
		if state ~= Enum.PlaybackState.Completed then
			return
		end
		local settle = TweenService:Create(uiScale, SETTLE, { Scale = 1 })
		activeTweens[uiScale] = settle
		settle:Play()
	end)
	pop:Play()
end

-- Call on input, before the server replies. `step` = combo or streak count (0 for the first hit):
-- each step raises the pitch a semitone, so a streak climbs a scale.
function FeelController.Echo(step: number, uiScale: UIScale?)
	local clamped = math.clamp(step, 0, Feel.MaxPitchSteps)
	playSfx(Feel.PitchStepRatio ^ clamped)
	FeelController.Haptic(false)
	if uiScale then
		FeelController.Punch(uiScale, Feel.PunchScale)
	end
end

-- Call when the server confirms a big moment (a KO, a crate result, a round win).
function FeelController.Payoff(uiScale: UIScale?)
	playSfx(Feel.PeakPitch)
	FeelController.Haptic(true)
	if uiScale then
		FeelController.Punch(uiScale, Feel.PeakPunchScale)
	end
end

-- Call when the server rejects a predicted action: a small, low "nope".
function FeelController.Deny(uiScale: UIScale?)
	playSfx(Feel.DenyPitch)
	if uiScale then
		FeelController.Punch(uiScale, Feel.DenyPunchScale)
	end
end

-- Native press haptics for a button (no script work per press).
function FeelController.BindButton(button: GuiButton)
	if tapHaptic then
		button.PressHapticEffect = tapHaptic
	end
end

return FeelController
