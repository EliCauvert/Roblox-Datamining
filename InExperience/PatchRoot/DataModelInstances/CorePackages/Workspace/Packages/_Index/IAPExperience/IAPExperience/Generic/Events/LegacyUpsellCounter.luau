-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return {
	LegacyUpsellShownCounter = {
		eventName = "LegacyUpsellShownCounter",
		throttlingPercentage = 100,
		description = "Counter on all legacy upsell shown",
		links = "",
		backends = {
			require(script:FindFirstAncestor("IAPExperience").Parent.LoggingProtocol).TelemetryBackends.Counter
		},
		lastUpdated = { 2025, 7, 15 }
	}
}