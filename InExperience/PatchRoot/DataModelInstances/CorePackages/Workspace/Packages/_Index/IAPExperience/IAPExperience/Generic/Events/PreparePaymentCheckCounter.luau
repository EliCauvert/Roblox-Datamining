-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return {
	eventName = "PreparePaymentCheckCounter",
	throttlingPercentage = 100,
	description = "Counter on all preparePayment check",
	links = "",
	backends = {
		require(script:FindFirstAncestor("IAPExperience").Parent.LoggingProtocol).TelemetryBackends.Counter
	},
	lastUpdated = { 2024, 9, 27 }
}