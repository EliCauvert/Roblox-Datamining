-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local LoggingProtocolModule = require(script:FindFirstAncestor("BuyRobuxRouting").Parent.LoggingProtocol)
local Data = {
	eventName = "BuyRobuxNewRoutingCallsite",
	throttlingPercentage = 10000,
	description = "Fires when a new Buy Robux routing callsite runs.",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 2026, 10, 21 }
}

return function(Callsite)
	-- upvalues: LoggingProtocolModule (copy), Data (copy)
	LoggingProtocolModule.default:logRobloxTelemetryCounter(Data, 1, { callsite = Callsite })
end