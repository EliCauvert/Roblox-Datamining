-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local LoggingProtocolModule = require(script:FindFirstAncestor("DiscoveryAnalytics").Parent.LoggingProtocol)
game:DefineFastInt("SortDeeplinkFailureEventThrottleHundrethsPercent", 10000)

return {
	eventName = "SortDeeplinkFailedCounter",
	description = "Tracks failures to resolve sort deeplinks",
	backends = { LoggingProtocolModule.TelemetryBackends.Counter },
	throttlingPercentage = game:GetFastInt("SortDeeplinkFailureEventThrottleHundrethsPercent"),
	lastUpdated = { 24, 10, 18 }
}