-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")

return {
	eventName = "InExperienceShop_Open",
	description = "Counter fired every time the in-experience shop window mounts. Intentionally not flag-gated and not latched -- closing-and-reopening within a session counts each time -- so it can serve as a session-independent denominator for engagement metrics that span the prefetch-on-join experiment.",
	links = "",
	backends = {
		require(InExperienceShop.Parent.LoggingProtocol).TelemetryBackends.Counter
	},
	lastUpdated = { 2026, 5, 17 },
	throttlingPercentage = require(InExperienceShop.Flags.FIntInExperienceShopTelemetryThrottleHundredthsPercent)
}