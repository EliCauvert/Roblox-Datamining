-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.3ms ]]

return {
	eventName = "InExperienceShop_GlobalIconClick",
	throttlingPercentage = 10000,
	description = "EventIngest event fired when the in-experience shop global top-bar icon is clicked.",
	links = "",
	backends = {
		require(script:FindFirstAncestor("InExperienceShop").Parent.LoggingProtocol).TelemetryBackends.EventIngest
	},
	lastUpdated = { 2026, 7, 6 }
}