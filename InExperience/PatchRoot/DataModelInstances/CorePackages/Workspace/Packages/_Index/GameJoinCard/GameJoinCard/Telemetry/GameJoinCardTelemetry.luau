-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.0ms ]]

local LoggingProtocolModule = require(script:FindFirstAncestor("GameJoinCard").Parent.LoggingProtocol)
local Data = {
	eventName = "mobileGameJoinCardBannerLoad",
	description = "MobileGameJoinCard banner image resolution outcomes; status custom field is one of Success / NotFound / Fallback / Failed.",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	throttlingPercentage = game:DefineFastInt("MobileGameJoinCardBannerLoadCounterThrottleHundredthsPercent", 10000),
	lastUpdated = { 2026, 5, 14 }
}
local Set = {
	Success = true,
	NotFound = true,
	Fallback = true,
	Failed = true
}
local Data1 = {
	eventName = "gameJoinCardActionsResolve",
	links = "",
	description = "Milliseconds a visible join card waited on JoinUserActions. status is Ready or Failed. surface is mobile or desktop.",
	backends = { LoggingProtocolModule.TelemetryBackends.Stats },
	throttlingPercentage = game:DefineFastInt("GameJoinCardActionsResolveStatThrottleHundredthsPercent", 10000),
	lastUpdated = { 2026, 10, 5 }
}
local Set1 = { Ready = true, Failed = true }

return {
	logBannerLoadResult = function(Status)
		-- upvalues: Set (copy), LoggingProtocolModule (copy), Data (copy)
		if Set[Status] then
			LoggingProtocolModule.default:logRobloxTelemetryCounter(Data, nil, { status = Status })
		end
	end,
	logActionsResolved = function(Value: number, Status, Surface)
		-- upvalues: Set1 (copy), LoggingProtocolModule (copy), Data1 (copy)
		if Set1[Status] then
			LoggingProtocolModule.default:logRobloxTelemetryStat(Data1, math.max(0, (math.floor(Value))), { status = Status, surface = Surface })
		end
	end
}