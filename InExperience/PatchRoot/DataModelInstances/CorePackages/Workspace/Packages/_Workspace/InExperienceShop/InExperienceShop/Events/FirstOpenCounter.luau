-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")

return {
	eventName = "InExperienceShop_FirstOpen",
	description = "Counter fired the first time the in-experience shop window mounts within a session, gated by `FFlagEnableShopPrefetch`. Acts as the denominator for the prefetch-hit-rate metric (`_FirstOpen_PrefetchHit / _FirstOpen`).",
	links = "",
	backends = {
		require(InExperienceShop.Parent.LoggingProtocol).TelemetryBackends.Counter
	},
	lastUpdated = { 2026, 5, 17 },
	throttlingPercentage = require(InExperienceShop.Flags.FIntInExperienceShopTelemetryThrottleHundredthsPercent)
}