--!strict
-- PlayerData: session-locked, autosaved player profiles with ProfileStore.
--
-- Needs src/server/Vendor/ProfileStore.luau: download it from the official source
-- (https://madstudioroblox.github.io/ProfileStore/ links the release) and read it before committing.
--
-- ProfileStore (API checked Dec 2026): session locking so a player can't load on two servers and
-- duplicate items; autosave every 300 s plus a final save when the session ends; LastSavedData for
-- confirming writes (Receipts uses it); Reconcile() to add new template fields to old data.
--
-- Other services act on a player only after PlayerData.OnLoaded fires for them.

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local ProfileStore = require(script.Parent.Parent.Vendor.ProfileStore)

export type Item = {
	id: string, -- server-generated UUID: the identity used for trades and audits
	kind: string,
	createdAt: number,
}

export type Data = {
	schemaVersion: number,
	coins: number,
	items: { [string]: Item }, -- keyed by Item.id
	purchaseLog: { string }, -- recent developer-product PurchaseIds (Receipts.luau)
	stats: { [string]: number },
}

local SCHEMA_VERSION = 1

local TEMPLATE: Data = {
	schemaVersion = SCHEMA_VERSION,
	coins = 0,
	items = {},
	purchaseLog = {},
	stats = {},
}

local PlayerStore = ProfileStore.New(Config.Data.StoreName, TEMPLATE)

local PlayerData = {}

local profiles: { [Player]: any } = {} -- ProfileStore Profile objects
local loadedCallbacks: { (player: Player, data: Data) -> () } = {}

-- Run `callback` for every player whose data is loaded: now for current players, later for new ones.
function PlayerData.OnLoaded(callback: (player: Player, data: Data) -> ())
	table.insert(loadedCallbacks, callback)
	for player, profile in profiles do
		task.spawn(callback, player, profile.Data)
	end
end

-- The player's live data table, or nil if it isn't loaded. Mutate it only on the server.
function PlayerData.Get(player: Player): Data?
	local profile = profiles[player]
	return if profile then profile.Data else nil
end

-- The raw ProfileStore profile (for Receipts and advanced use).
function PlayerData.GetProfile(player: Player): any
	return profiles[player]
end

-- True on a player's first ever session (use it to gate the onboarding funnel).
function PlayerData.IsFirstSession(player: Player): boolean
	local profile = profiles[player]
	return profile ~= nil and profile.SessionLoadCount <= 1
end

-- Grant a unique item with a server-generated UUID. Returns nil if the data isn't loaded.
function PlayerData.GrantItem(player: Player, kind: string): Item?
	local data = PlayerData.Get(player)
	if not data then
		return nil
	end
	local item: Item = {
		id = HttpService:GenerateGUID(false),
		kind = kind,
		createdAt = os.time(),
	}
	data.items[item.id] = item
	return item
end

-- Move old data forward. Add a branch per schema change; never remove old branches.
local function migrate(data: Data)
	if data.schemaVersion < SCHEMA_VERSION then
		-- e.g. if data.schemaVersion < 2 then ... end
		data.schemaVersion = SCHEMA_VERSION
	end
end

local function onPlayerAdded(player: Player)
	local profile = PlayerStore:StartSessionAsync(`Player_{player.UserId}`, {
		Cancel = function()
			return player.Parent ~= Players
		end,
	})

	if profile == nil then
		-- Load failed, or the player left while loading.
		if player.Parent == Players then
			player:Kick("Your data couldn't be loaded. Please rejoin.")
		end
		return
	end

	profile:AddUserId(player.UserId) -- for data-erasure requests
	profile:Reconcile()
	migrate(profile.Data)

	profile.OnSessionEnd:Connect(function()
		profiles[player] = nil
		player:Kick("Your data was loaded on another server. Please rejoin.")
	end)

	if player.Parent ~= Players then
		profile:EndSession()
		return
	end

	profiles[player] = profile
	for _, callback in loadedCallbacks do
		task.spawn(callback, player, profile.Data)
	end
end

local function onPlayerRemoving(player: Player)
	local profile = profiles[player]
	if profile then
		profile:EndSession()
	end
end

function PlayerData.Start()
	for _, player in Players:GetPlayers() do
		task.spawn(onPlayerAdded, player)
	end
	Players.PlayerAdded:Connect(onPlayerAdded)
	Players.PlayerRemoving:Connect(onPlayerRemoving)
end

return PlayerData
