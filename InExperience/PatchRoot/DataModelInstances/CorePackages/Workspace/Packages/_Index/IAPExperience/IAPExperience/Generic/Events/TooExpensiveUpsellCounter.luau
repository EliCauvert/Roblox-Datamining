-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local LoggingProtocolModule = require(script:FindFirstAncestor("IAPExperience").Parent.LoggingProtocol)

return {
	TooExpensiveUpsellShownCounter = {
		eventName = "TooExpensiveUpsellShownCounter",
		throttlingPercentage = 100,
		description = "Counter fired when Robux too expensive upsell modal shown",
		links = "",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		lastUpdated = { 2025, 7, 29 }
	},
	TooExpensiveUpsellFallbackShownCounter = {
		eventName = "TooExpensiveUpsellFallbackShownCounter",
		throttlingPercentage = 100,
		description = "Counter fired when Robux too expensive fallback modal shown",
		links = "",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		lastUpdated = { 2025, 7, 29 }
	},
	TooExpensiveUnifiedUpsellShownCounter = {
		eventName = "TooExpensiveUnifiedUpsellShownCounter",
		throttlingPercentage = 100,
		description = "Counter fired when Robux too expensive unified upsell modal shown",
		links = "",
		backends = { LoggingProtocolModule.TelemetryBackends.Counter },
		lastUpdated = { 2025, 9, 29 }
	}
}