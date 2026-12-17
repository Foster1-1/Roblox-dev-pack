--!strict
-- EXAMPLE SERVICE: shows how the template modules fit together. Delete it, with Config.Coins.
--
-- Coins are parts in workspace.Coins. The client fires Remotes.Collect(coinPart) when the player
-- touches one. The server decides everything that matters: the coin must be a real coin under
-- workspace.Coins, not already taken, and near the player; the value comes from Config, never from
-- the client. A developer product (Config.Products.CoinPack) sells coins through Receipts.

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Config = require(ReplicatedStorage.Shared.Config)
local PlayerData = require(script.Parent.PlayerData)
local Receipts = require(script.Parent.Receipts)
local Telemetry = require(script.Parent.Telemetry)
local RemoteGuard = require(script.Parent.Parent.Lib.RemoteGuard)

local Coins = {}

function Coins.Init()
	Receipts.Register(Config.Products.CoinPack, function(player, data, _receipt)
		data.coins += Config.Products.CoinPackAmount
		Telemetry.CurrencySource(
			player,
			"Coins",
			Config.Products.CoinPackAmount,
			data.coins,
			Enum.AnalyticsEconomyTransactionType.IAP.Name,
			"CoinPack"
		)
		return true
	end)
end

function Coins.Start()
	local coinsFolder = Workspace:FindFirstChild("Coins")
	if not coinsFolder then
		warn("[Coins] example inactive: no workspace.Coins folder")
		return
	end

	local remotes = ReplicatedStorage:FindFirstChild("Remotes")
	if not remotes then
		remotes = Instance.new("Folder")
		remotes.Name = "Remotes"
		remotes.Parent = ReplicatedStorage
	end
	local collect = Instance.new("RemoteEvent")
	collect.Name = "Collect"
	collect.Parent = remotes

	RemoteGuard.connect(collect, {
		args = { RemoteGuard.instanceOf("BasePart", coinsFolder) },
		burst = Config.Coins.CollectBurst,
		ratePerSecond = Config.Coins.CollectPerSecond,
	}, function(player: Player, coin: BasePart)
		if not RemoteGuard.isNear(player, coin.Position, Config.Coins.PickupRange) then
			return
		end
		local data = PlayerData.Get(player)
		if not data then
			return
		end
		-- Destroying it first means a second, racing call fails validation (no longer under workspace.Coins).
		coin:Destroy()
		data.coins += Config.Coins.Value
		Telemetry.AddCurrencySource(
			player,
			"Coins",
			Config.Coins.Value,
			data.coins,
			Enum.AnalyticsEconomyTransactionType.Gameplay.Name
		)
		Telemetry.Onboarding(player, 4) -- FirstReward
	end)
end

return Coins
