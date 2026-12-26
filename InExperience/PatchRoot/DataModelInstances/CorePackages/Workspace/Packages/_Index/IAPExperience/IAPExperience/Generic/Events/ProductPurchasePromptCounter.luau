-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

return {
	ProductPurchasePromptCounter = {
		eventName = "ProductPurchaseErrorPromptShownCounter",
		throttlingPercentage = 100,
		description = "Counter on all product purchase error prompt shown",
		links = "",
		backends = {
			require(script:FindFirstAncestor("IAPExperience").Parent.LoggingProtocol).TelemetryBackends.Counter
		},
		lastUpdated = { 2025, 8, 26 }
	}
}