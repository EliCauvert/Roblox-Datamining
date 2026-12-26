-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.1ms ]]

local Songbird = script:FindFirstAncestor("Songbird")
local LoggingProtocolModule = require(Songbird.Parent.LoggingProtocol)
local _ = require(Songbird.Analytics.AnalyticActions)
local Data = {
	eventName = "AudioPlayerEvents",
	description = " Analytics for AudioPlayer component to track playback, favoriting, and reporting flows ",
	links = "",
	backends = { LoggingProtocolModule.TelemetryBackends.EventIngest },
	throttlingPercentage = require(Songbird.Flags.getFIntSongbirdTelemetryThrottle)(),
	lastUpdated = { 25, 10, 24 }
}

local function createCounterEventConfig(Action)
	-- upvalues: Data (copy), LoggingProtocolModule (copy)
	return {
		eventName = `{Data.eventName}_{Action}`,
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		throttlingPercentage = Data.throttlingPercentage,
		lastUpdated = Data.lastUpdated,
		description = Data.description,
		links = Data.links
	}
end

return function(p1)
	-- upvalues: createCounterEventConfig (copy), LoggingProtocolModule (copy), Data (copy)
	local CounterEventConfig = createCounterEventConfig(p1.action)
	LoggingProtocolModule.default:logRobloxTelemetryEvent(Data, nil, p1)
	LoggingProtocolModule.default:logRobloxTelemetryCounter(CounterEventConfig, 1)
end