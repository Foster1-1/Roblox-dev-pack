--!strict
-- Every tuning number in one place. Balance patches should touch only this file.
-- Mirror economy numbers in studio/economy.json and run brick-by-brick/scripts/pacing.py after changes.

local Config = {}

Config.Feel = {
	-- One semitone per combo/streak step (2^(1/12) ≈ 1.0595). Anticipation and resolution both read as reward.
	PitchStepRatio = 2 ^ (1 / 12),
	MaxPitchSteps = 8,
	PeakPitch = 1.5,
	DenyPitch = 0.7,
	PunchScale = 1.09,
	PeakPunchScale = 1.18,
	DenyPunchScale = 0.94,
	-- HapticEffect custom waveforms: { time in milliseconds, intensity 0..1 } (HapticEffect docs, Dec 2026)
	TapWaveform = { { 0, 0.75 }, { 35, 0.15 }, { 60, 0 } },
	PayoffWaveform = { { 0, 0.45 }, { 40, 1 }, { 110, 0 } },
}

Config.Net = {
	-- Default token bucket per player per remote: burst capacity, then refill per second.
	DefaultBurst = 10,
	DefaultRatePerSecond = 5,
	-- How many rejected calls per player get a warning in the server log (the rest are dropped silently).
	MaxRejectWarnings = 5,
}

Config.Data = {
	StoreName = "PlayerData_v1",
	PurchaseLogSize = 100,
	ReceiptSaveTimeout = 15, -- seconds to wait for a purchase record to reach the DataStore
}

Config.Analytics = {
	-- Onboarding funnel: step number -> name, one per first-session window (playbook ch. 06).
	OnboardingSteps = {
		"Joined",
		"SawHook_5s",
		"FirstAction_15s",
		"FirstReward_45s",
		"FirstVisibleUpgrade_120s",
		"StartedLoopTwo_180s",
	},
	FlushSeconds = 60, -- aggregated currency events are flushed this often
}

-- Example service settings (Services/Coins.luau). Delete with the example.
Config.Coins = {
	Value = 5,
	PickupRange = 12, -- studs between the player's root part and the coin
	CollectBurst = 8,
	CollectPerSecond = 4,
}

Config.Products = {
	CoinPack = 0, -- developer product ID from Creator Hub; 0 = not set up yet
	CoinPackAmount = 500,
}

return Config
