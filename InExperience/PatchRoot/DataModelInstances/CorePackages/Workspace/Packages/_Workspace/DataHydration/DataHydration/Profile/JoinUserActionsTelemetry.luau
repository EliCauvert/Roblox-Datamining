-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local LoggingProtocolModule = require(script:FindFirstAncestor("DataHydration").Parent.LoggingProtocol)
local Data = {
	eventName = "joinUserActionsFetch",
	description = "JoinUserActions request outcomes; status custom field is Success or Failed.",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	throttlingPercentage = game:DefineFastInt("JoinUserActionsFetchCounterThrottleHundredthsPercent", 10000),
	lastUpdated = { 2026, 9, 30 }
}
local Set = { Success = true, Failed = true }

return {
	logFetchResult = function(Status)
		-- upvalues: Set (copy), LoggingProtocolModule (copy), Data (copy)
		if Set[Status] then
			LoggingProtocolModule.default:logRobloxTelemetryCounter(Data, nil, { status = Status })
		end
	end
}