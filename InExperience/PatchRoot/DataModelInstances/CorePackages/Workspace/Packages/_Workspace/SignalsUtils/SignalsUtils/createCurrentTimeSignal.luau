-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local RunService = game:GetService("RunService")
local SignalsModule = require(script:FindFirstAncestor("SignalsUtils").Parent.Signals)
local Meta = setmetatable({}, { __mode = "v" })
local HeartbeatConnection = nil

local function maybeDisconnect() --[[ Line: 18 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Meta (copy), HeartbeatConnection (ref)
	if next(Meta) == nil and HeartbeatConnection then
		HeartbeatConnection:Disconnect()
		HeartbeatConnection = nil
	end
end

local function onHeartbeat()
	-- upvalues: Meta (copy), HeartbeatConnection (ref), maybeDisconnect (copy)
	maybeDisconnect()
	if not HeartbeatConnection then return end
	local ClockTime = os.clock()
	
	for i, Value in Meta do
		if i <= ClockTime - Value.lastTick then
			Value.lastTick = ClockTime
			Value.setter(DateTime.now().UnixTimestamp)
		end
	end
end

local function ensureConnection() --[[ Line: 40 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: HeartbeatConnection (ref), RunService (copy), onHeartbeat (copy)
	if not HeartbeatConnection then
		HeartbeatConnection = RunService.Heartbeat:Connect(onHeartbeat)
	end
end

return function(p1)
	-- upvalues: Meta (copy), SignalsModule (copy), HeartbeatConnection (ref), RunService (copy), onHeartbeat (copy), ensureConnection (copy)
	local p2 = p1 or 30
	
	if not Meta[p2] then
		local Signal, Signal2 = SignalsModule.createSignal(DateTime.now().UnixTimestamp)
		Meta[p2] = { getter = Signal, setter = Signal2, lastTick = os.clock() }
		ensureConnection()
	end
	local Entry = Meta[p2]
	
	return function(p3)
		-- upvalues: Entry (copy)
		return Entry.getter(p3)
	end
end