--!strict
-- Receipts: idempotent developer-product purchases.
--
-- Roblox calls ProcessReceipt again for every receipt not answered with PurchaseGranted,
-- including after server crashes. So:
--   1. data not loaded on this server        -> NotProcessedYet (Roblox retries later)
--   2. PurchaseId already recorded and saved -> PurchaseGranted, grant nothing
--   3. otherwise grant + record the PurchaseId in the same profile, save, wait until
--      LastSavedData contains it, then PurchaseGranted (timeout -> NotProcessedYet)
-- The grant and the record are saved together, so a retry can never grant twice.
--
-- Register products in another service's Init():
--   Receipts.Register(Config.Products.CoinPack, function(player, data, receipt)
--   	data.coins += Config.Products.CoinPackAmount
--   	return true -- false or an error = not granted; Roblox will retry
--   end)
-- Handlers only mutate `data`. Don't yield, don't touch other systems before returning true.

local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)
local PlayerData = require(script.Parent.PlayerData)

export type Handler = (player: Player, data: PlayerData.Data, receipt: any) -> boolean

local Receipts = {}

local handlers: { [number]: Handler } = {}

function Receipts.Register(productId: number, handler: Handler)
	if productId == 0 then
		return -- product not set up in Config yet
	end
	handlers[productId] = handler
end

local function isSaved(profile: any, purchaseId: string): boolean
	local saved = profile.LastSavedData
	return saved ~= nil and saved.purchaseLog ~= nil and table.find(saved.purchaseLog, purchaseId) ~= nil
end

local function waitUntilSaved(profile: any, purchaseId: string): boolean
	if isSaved(profile, purchaseId) then
		return true
	end
	profile:Save()
	local deadline = os.clock() + Config.Data.ReceiptSaveTimeout
	while os.clock() < deadline do
		task.wait(0.25)
		if isSaved(profile, purchaseId) then
			return true
		end
		if not profile:IsActive() then
			break
		end
	end
	return isSaved(profile, purchaseId)
end

local function processReceipt(receipt: any): Enum.ProductPurchaseDecision
	local player = Players:GetPlayerByUserId(receipt.PlayerId)
	if not player then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end
	local profile = PlayerData.GetProfile(player)
	if profile == nil or not profile:IsActive() then
		return Enum.ProductPurchaseDecision.NotProcessedYet
	end

	local data = profile.Data :: PlayerData.Data
	local purchaseId = tostring(receipt.PurchaseId)

	if table.find(data.purchaseLog, purchaseId) == nil then
		local handler = handlers[receipt.ProductId]
		if not handler then
			warn(`[Receipts] no handler registered for product {receipt.ProductId}`)
			return Enum.ProductPurchaseDecision.NotProcessedYet
		end
		local ok, granted = pcall(handler, player, data, receipt)
		if not ok or granted ~= true then
			warn(`[Receipts] product {receipt.ProductId} not granted for purchase {purchaseId}: {granted}`)
			return Enum.ProductPurchaseDecision.NotProcessedYet
		end
		table.insert(data.purchaseLog, purchaseId)
		while #data.purchaseLog > Config.Data.PurchaseLogSize do
			table.remove(data.purchaseLog, 1)
		end
	end

	if waitUntilSaved(profile, purchaseId) then
		return Enum.ProductPurchaseDecision.PurchaseGranted
	end
	return Enum.ProductPurchaseDecision.NotProcessedYet
end

function Receipts.Start()
	MarketplaceService.ProcessReceipt = processReceipt
end

return Receipts
