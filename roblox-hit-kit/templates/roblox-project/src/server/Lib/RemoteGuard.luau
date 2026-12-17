--!strict
-- RemoteGuard: server-side validation and per-player rate limiting for RemoteEvents.
--
-- Exploiters send wrong types, NaN, inf, huge numbers, extra arguments, other players' items and
-- hundreds of calls a second. Every RemoteEvent handler should go through RemoteGuard.connect:
--
--   local G = RemoteGuard
--   G.connect(remotes.Attack, {
--   	args = { G.oneOf({ "Left", "Right", "Up" }), G.number(0, 1) },
--   	burst = 6,
--   	ratePerSecond = 4,
--   }, function(player: Player, direction: string, charge: number)
--   	-- types and ranges are already checked; still check state, cooldown, ownership, distance
--   end)
--
-- Validation stops bad input. Game rules (is the player alive, is the item theirs, is the
-- cooldown over, is the target in range) still belong in the handler: see RemoteGuard.isNear.

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Config = require(ReplicatedStorage.Shared.Config)

export type Validator = (value: any) -> boolean

export type Options = {
	args: { Validator },
	burst: number?,
	ratePerSecond: number?,
	allowExtraArgs: boolean?,
	onReject: ((player: Player, reason: string) -> ())?,
}

local RemoteGuard = {}

-- Validators ------------------------------------------------------------------

local function isFinite(n: number): boolean
	return n == n and n ~= math.huge and n ~= -math.huge
end

-- A finite number, optionally within [min, max].
function RemoteGuard.number(min: number?, max: number?): Validator
	return function(value: any): boolean
		if typeof(value) ~= "number" or not isFinite(value) then
			return false
		end
		if min ~= nil and value < min then
			return false
		end
		if max ~= nil and value > max then
			return false
		end
		return true
	end
end

-- A whole number, optionally within [min, max].
function RemoteGuard.integer(min: number?, max: number?): Validator
	local inRange = RemoteGuard.number(min, max)
	return function(value: any): boolean
		return inRange(value) and value % 1 == 0
	end
end

-- Valid UTF-8 text of at most maxLength bytes.
function RemoteGuard.text(maxLength: number): Validator
	return function(value: any): boolean
		return typeof(value) == "string" and #value <= maxLength and utf8.len(value) ~= nil
	end
end

function RemoteGuard.boolean(): Validator
	return function(value: any): boolean
		return typeof(value) == "boolean"
	end
end

-- One of a fixed set of strings (directions, item kinds, menu names).
function RemoteGuard.oneOf(allowed: { string }): Validator
	local set: { [string]: true } = {}
	for _, s in allowed do
		set[s] = true
	end
	return function(value: any): boolean
		return typeof(value) == "string" and set[value] == true
	end
end

-- A finite Vector3, optionally no longer than maxMagnitude (use for directions: maxMagnitude 1.01).
function RemoteGuard.vector3(maxMagnitude: number?): Validator
	return function(value: any): boolean
		if typeof(value) ~= "Vector3" then
			return false
		end
		if not (isFinite(value.X) and isFinite(value.Y) and isFinite(value.Z)) then
			return false
		end
		return maxMagnitude == nil or value.Magnitude <= maxMagnitude
	end
end

-- An Instance of the given class, optionally required to sit under `ancestor`
-- (e.g. workspace.Coins), so a client can't point at arbitrary objects.
function RemoteGuard.instanceOf(className: string, ancestor: Instance?): Validator
	return function(value: any): boolean
		if typeof(value) ~= "Instance" or not value:IsA(className) then
			return false
		end
		return ancestor == nil or value:IsDescendantOf(ancestor)
	end
end

function RemoteGuard.optional(inner: Validator): Validator
	return function(value: any): boolean
		return value == nil or inner(value)
	end
end

-- Game-rule helper: is the player's character within maxDistance studs of position?
function RemoteGuard.isNear(player: Player, position: Vector3, maxDistance: number): boolean
	local character = player.Character
	if not character then
		return false
	end
	local root = character:FindFirstChild("HumanoidRootPart")
	if not root or not root:IsA("BasePart") then
		return false
	end
	return ((root :: BasePart).Position - position).Magnitude <= maxDistance
end

-- Rate limiting ---------------------------------------------------------------

type Bucket = { tokens: number, last: number }

local buckets: { [Player]: { [string]: Bucket } } = {}
local rejectCounts: { [Player]: number } = {}

local function take(player: Player, key: string, burst: number, ratePerSecond: number): boolean
	local perPlayer = buckets[player]
	if not perPlayer then
		perPlayer = {}
		buckets[player] = perPlayer
	end
	local now = os.clock()
	local bucket = perPlayer[key]
	if not bucket then
		bucket = { tokens = burst, last = now }
		perPlayer[key] = bucket
	end
	bucket.tokens = math.min(burst, bucket.tokens + (now - bucket.last) * ratePerSecond)
	bucket.last = now
	if bucket.tokens < 1 then
		return false
	end
	bucket.tokens -= 1
	return true
end

local function reject(player: Player, remoteName: string, reason: string, options: Options)
	local count = (rejectCounts[player] or 0) + 1
	rejectCounts[player] = count
	if count <= Config.Net.MaxRejectWarnings then
		warn(`[RemoteGuard] {remoteName} rejected a call from {player.UserId}: {reason}`)
	end
	local callback = options.onReject
	if callback then
		callback(player, reason)
	end
end

-- Connect a validated, rate-limited handler to a RemoteEvent.
function RemoteGuard.connect(
	remote: RemoteEvent,
	options: Options,
	handler: (player: Player, ...any) -> ()
): RBXScriptConnection
	local remoteName = remote:GetFullName()
	local burst = options.burst or Config.Net.DefaultBurst
	local ratePerSecond = options.ratePerSecond or Config.Net.DefaultRatePerSecond
	local validators = options.args

	return remote.OnServerEvent:Connect(function(player: Player, ...: any)
		if not take(player, remoteName, burst, ratePerSecond) then
			reject(player, remoteName, "rate limit", options)
			return
		end
		local argCount = select("#", ...)
		if argCount > #validators and not options.allowExtraArgs then
			reject(player, remoteName, `too many arguments ({argCount})`, options)
			return
		end
		local args = table.pack(...)
		for index, validate in validators do
			if not validate(args[index]) then
				reject(player, remoteName, `bad argument #{index}`, options)
				return
			end
		end
		handler(player, ...)
	end)
end

Players.PlayerRemoving:Connect(function(player: Player)
	buckets[player] = nil
	rejectCounts[player] = nil
end)

return RemoteGuard
