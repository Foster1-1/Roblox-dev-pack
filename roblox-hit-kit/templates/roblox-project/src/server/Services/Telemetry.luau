--!strict
-- Telemetry: server-side AnalyticsService events, shaped for the Home-recommendation signals.
--
-- Rules (AnalyticsService docs, Dec 2026):
--   * Funnel events fire only from the server, in published games (not in Studio).
--   * Up to 3 custom fields (CustomField01..03), string values, at most 8,000 value combinations.
--   * There is a global rate limit: never log in loops or per frame. High-frequency currency
--     gains go through AddCurrencySource, which aggregates and flushes every FlushSeconds.
--   * No personal data in custom fields (names, chat, anything the player typed).

local AnalyticsService = game:GetService("AnalyticsService")
local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local PlayerData = require(script.Parent.PlayerData)

local Telemetry = {}

local FIELD_1 = Enum.AnalyticsCustomFieldKeys.CustomField01.Name
local FIELD_2 = Enum.AnalyticsCustomFieldKeys.CustomField02.Name
local FIELD_3 = Enum.AnalyticsCustomFieldKeys.CustomField03.Name

local function fields(a: string?, b: string?, c: string?): { [string]: string }?
	if a == nil and b == nil and c == nil then
		return nil
	end
	local result: { [string]: string } = {}
	if a then
		result[FIELD_1] = a
	end
	if b then
		result[FIELD_2] = b
	end
	if c then
		result[FIELD_3] = c
	end
	return result
end

-- Onboarding funnel ---------------------------------------------------------------

local loggedSteps: { [Player]: { [number]: true } } = {}

-- Log a first-session step (numbers and names in Config.Analytics.OnboardingSteps).
-- Only on the player's first session, once per step. `deviceClass` e.g. "Phone" | "Tablet" | "PC" | "Console".
function Telemetry.Onboarding(player: Player, step: number, deviceClass: string?)
	local stepName = Config.Analytics.OnboardingSteps[step]
	if stepName == nil or not PlayerData.IsFirstSession(player) then
		return
	end
	local done = loggedSteps[player]
	if not done then
		done = {}
		loggedSteps[player] = done
	end
	if done[step] then
		return
	end
	done[step] = true
	AnalyticsService:LogOnboardingFunnelStepEvent(player, step, stepName, fields(deviceClass))
end

-- Journeys (branching paths; configure stages and nodes in Creator Hub first) --------

-- A new session ID per attempt of a repeatable journey (e.g. each match, each shop visit).
function Telemetry.NewJourneySession(): string
	return HttpService:GenerateGUID(false)
end

function Telemetry.Journey(player: Player, journeyName: string, nodeName: string, sessionId: string, cohort: string?)
	AnalyticsService:LogJourneyEvent(player, journeyName, nodeName, sessionId, fields(cohort))
end

-- Progression ------------------------------------------------------------------------

export type ProgressionStatus = "Start" | "Complete" | "Fail"

local PROGRESSION: { [ProgressionStatus]: Enum.AnalyticsProgressionType } = {
	Start = Enum.AnalyticsProgressionType.Start,
	Complete = Enum.AnalyticsProgressionType.Complete,
	Fail = Enum.AnalyticsProgressionType.Fail,
}

function Telemetry.Progression(player: Player, path: string, status: ProgressionStatus, level: number, levelName: string?)
	AnalyticsService:LogProgressionEvent(player, path, PROGRESSION[status], level, levelName or "")
end

-- Economy (sources vs sinks per currency) --------------------------------------------

-- transactionType: an Enum.AnalyticsEconomyTransactionType name:
-- IAP, Shop, Gameplay, ContextualPurchase, TimedReward, Onboarding.
function Telemetry.CurrencySink(
	player: Player,
	currency: string,
	amount: number,
	endingBalance: number,
	transactionType: string,
	itemSku: string?
)
	if amount <= 0 then
		return
	end
	AnalyticsService:LogEconomyEvent(
		player,
		Enum.AnalyticsEconomyFlowType.Sink,
		currency,
		amount,
		endingBalance,
		transactionType,
		itemSku or ""
	)
end

function Telemetry.CurrencySource(
	player: Player,
	currency: string,
	amount: number,
	endingBalance: number,
	transactionType: string,
	itemSku: string?
)
	if amount <= 0 then
		return
	end
	AnalyticsService:LogEconomyEvent(
		player,
		Enum.AnalyticsEconomyFlowType.Source,
		currency,
		amount,
		endingBalance,
		transactionType,
		itemSku or ""
	)
end

-- Aggregated sources for high-frequency gains (every hit, every pickup).
type Pending = { amount: number, endingBalance: number, currency: string, transactionType: string }
local pending: { [Player]: { [string]: Pending } } = {}

function Telemetry.AddCurrencySource(
	player: Player,
	currency: string,
	amount: number,
	endingBalance: number,
	transactionType: string
)
	if amount <= 0 then
		return
	end
	local perPlayer = pending[player]
	if not perPlayer then
		perPlayer = {}
		pending[player] = perPlayer
	end
	local key = currency .. "|" .. transactionType
	local entry = perPlayer[key]
	if entry then
		entry.amount += amount
		entry.endingBalance = endingBalance
	else
		perPlayer[key] = {
			amount = amount,
			endingBalance = endingBalance,
			currency = currency,
			transactionType = transactionType,
		}
	end
end

local function flush(player: Player)
	local perPlayer = pending[player]
	if not perPlayer then
		return
	end
	pending[player] = nil
	for _, entry in perPlayer do
		Telemetry.CurrencySource(player, entry.currency, entry.amount, entry.endingBalance, entry.transactionType)
	end
end

function Telemetry.Start()
	PlayerData.OnLoaded(function(player: Player)
		Telemetry.Onboarding(player, 1) -- Joined
	end)
	Players.PlayerRemoving:Connect(function(player: Player)
		flush(player)
		loggedSteps[player] = nil
	end)
	while true do
		task.wait(Config.Analytics.FlushSeconds)
		for player in pending do
			flush(player)
		end
	end
end

return Telemetry
