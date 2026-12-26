-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local LoggingProtocolModule = require(script:FindFirstAncestor("BuyRobuxRouting").Parent.LoggingProtocol)
local Data = {
	eventName = "BuyRobuxRoutingDecision",
	throttlingPercentage = 10000,
	description = "Fires when new Buy Robux routing chooses a destination.",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	lastUpdated = { 2026, 10, 21 }
}

return function(Destination, Reason)
	-- upvalues: LoggingProtocolModule (copy), Data (copy)
	LoggingProtocolModule.default:logRobloxTelemetryCounter(Data, 1, { destination = Destination, reason = Reason })
end