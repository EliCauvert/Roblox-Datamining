-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")

return {
	eventName = "InExperienceShop_PrefetchOnJoin_Retried",
	description = "Counter fired each time the join-time prefetch schedules a retry after a transient fetch error under `FFlagHideShopMenuOnFailure`. One increment per scheduled retry, logged at the decision site (so users who leave during backoff still count). Ratio against `_Fired_PrimaryPath`/`_Fired_FallbackPath` approximates retries per prefetch lifecycle.",
	links = "",
	backends = {
		require(InExperienceShop.Parent.LoggingProtocol).TelemetryBackends.Counter
	},
	lastUpdated = { 2026, 5, 17 },
	throttlingPercentage = require(InExperienceShop.Flags.FIntInExperienceShopTelemetryThrottleHundredthsPercent)
}