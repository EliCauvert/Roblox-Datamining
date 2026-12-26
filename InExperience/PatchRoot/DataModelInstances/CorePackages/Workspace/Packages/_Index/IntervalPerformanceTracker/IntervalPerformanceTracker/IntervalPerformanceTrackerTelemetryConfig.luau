-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.7ms ]]

local LoggingProtocolModule = require(script:FindFirstAncestor("IntervalPerformanceTracker").Parent.LoggingProtocol)
game:DefineFastInt("IntervalPerformanceTrackerEventThrottleHundrethsPercent", 10000)

return {
	eventName = "luaIntervalPerformanceTrackerTelemetry",
	description = "Report lua performance tracking metrics to Grafana.",
	links = "https://roblox.atlassian.net/wiki/spaces/USER/pages/2379481365/Parallelize+work+through+the+new+multi-threading+API",
	backends = { LoggingProtocolModule.TelemetryBackends.Points },
	throttlingPercentage = game:GetFastInt("IntervalPerformanceTrackerEventThrottleHundrethsPercent"),
	lastUpdated = { 24, 1, 10 }
}