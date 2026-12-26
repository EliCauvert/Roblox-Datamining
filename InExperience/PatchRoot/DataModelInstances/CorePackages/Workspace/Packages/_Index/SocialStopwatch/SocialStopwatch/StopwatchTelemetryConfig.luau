-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return {
	eventName = "SocialStopwatchTelementy",
	description = "Report errors with using the Social Time Stopwatch Library.",
	links = "",
	backends = {
		require(script:FindFirstAncestor("SocialStopwatch").Parent.LoggingProtocol).default.TelemetryBackends.Points
	},
	throttlingPercentage = game:DefineFastInt("SocialStopwatchTelementyThrottleHundrethsPercent", 10000),
	lastUpdated = { 24, 5, 6 }
}