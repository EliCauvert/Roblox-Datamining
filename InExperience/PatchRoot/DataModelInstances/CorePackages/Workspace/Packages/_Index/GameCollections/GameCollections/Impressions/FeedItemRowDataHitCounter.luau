-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return {
	eventName = "feedItemRowDataHitCounter",
	description = "Count the number of times feed item row data is accessible when game impression is sent",
	backends = {
		require(script:FindFirstAncestor("GameCollections").Parent.LoggingProtocol).TelemetryBackends.Counter
	},
	throttlingPercentage = require(script.Parent.FIntFeedItemRowDataCounterThrottle),
	lastUpdated = { 24, 5, 29 }
}