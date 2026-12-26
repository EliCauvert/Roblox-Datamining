-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local InExperienceShop = script:FindFirstAncestor("InExperienceShop")

return {
	eventName = "InExperienceShop_ProductInfo_FailedItems",
	description = "Counter incremented by the number of items whose `GetProductInfoAsync` lookup failed (or was missing) during a single `buildShopDataFromWidgets` call -- i.e. items that the user would have seen as missing tiles before the on-reopen recovery path retries them. Emitted once per fetch, only when at least one item failed, with the failure count as the increment value. Use to track baseline `GetProductInfo` reliability and to size the population the on-reopen refresh-recovery path is recovering for.",
	links = "",
	backends = {
		require(InExperienceShop.Parent.LoggingProtocol).TelemetryBackends.Counter
	},
	lastUpdated = { 2026, 5, 20 },
	throttlingPercentage = require(InExperienceShop.Flags.FIntInExperienceShopTelemetryThrottleHundredthsPercent)
}