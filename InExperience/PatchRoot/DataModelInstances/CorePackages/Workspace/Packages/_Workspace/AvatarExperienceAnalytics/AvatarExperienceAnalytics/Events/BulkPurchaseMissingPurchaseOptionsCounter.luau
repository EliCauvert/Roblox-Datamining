local AvatarExperienceAnalytics = script:FindFirstAncestor("AvatarExperienceAnalytics")

return {
	eventName = "BulkPurchaseMissingPurchaseOptionsCounter",
	description = "Counter fired when bulk purchase server response contains at least one item missing purchaseOptions.",
	links = "",
	backends = {
		require(AvatarExperienceAnalytics.Parent.LoggingProtocol).TelemetryBackends.Counter
	},
	lastUpdated = { 2026, 5, 7 },
	throttlingPercentage = require(AvatarExperienceAnalytics.Flags.FIntBulkPurchaseMissingPurchaseOptionsCounterThrottleHundredthsPercent)()
}