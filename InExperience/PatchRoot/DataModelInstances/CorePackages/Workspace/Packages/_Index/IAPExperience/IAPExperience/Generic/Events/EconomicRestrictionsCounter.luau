-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local _ = require(script:FindFirstAncestor("IAPExperience").Parent.LoggingProtocol)

return {
	EconomicRestrictionsPromptCounter = {
		eventName = "InAppEconomicRestrictionPromptShown",
		description = "Counter for tracking the number of times the in-app economic restriction prompt is shown",
		backends = { "RobloxTelemetryCounter" },
		lastUpdated = { 2025, 8, 19 }
	},
	UniversalEconomicRestrictionsCounter = {
		eventName = "UniversalEconomicRestrictionPromptShown",
		description = "Counter for tracking the number of times economic restriction prompt is shown for all surfaces",
		backends = { "RobloxTelemetryCounter" },
		lastUpdated = { 2025, 8, 25 }
	},
	EconomicRestrictionsSurface = {
		InExperience = "InExperience",
		Gamepass = "Gamepass",
		DeveloperProduct = "DeveloperProduct",
		BulkPurchase = "BulkPurchase",
		AvatarExperience = "AvatarExperience",
		AvatarExperienceLook = "AvatarExperienceLook"
	}
}