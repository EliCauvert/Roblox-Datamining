-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local CloudClientOffer = script:FindFirstAncestor("CloudClientOffer")
local _ = require(CloudClientOffer.createCloudClientOffer)
local FIntLuaAppCloudClientRobloxRealityDemoMinutesModule = require(CloudClientOffer.Flags.FIntLuaAppCloudClientRobloxRealityDemoMinutes)
local FStringLuaAppCloudClientRobloxRealityNameModule = require(CloudClientOffer.Flags.FStringLuaAppCloudClientRobloxRealityName)

return {
	RobloxReality = {
		title = {
			"Feature.CloudClient.Heading.RobloxRealityOffer",
			productName = FStringLuaAppCloudClientRobloxRealityNameModule
		},
		body = {
			"Feature.CloudClient.Description.RobloxRealityOffer",
			productName = FStringLuaAppCloudClientRobloxRealityNameModule
		},
		features = {
			{
				"Feature.CloudClient.Label.RobloxRealityDemoLength",
				minutes = FIntLuaAppCloudClientRobloxRealityDemoMinutesModule
			},
			"Feature.CloudClient.Label.RobloxRealityGraphics",
			"Feature.CloudClient.Label.RobloxRealityPlusOnly"
		},
		accept = {
			"Feature.CloudClient.Action.TryRobloxReality",
			productName = FStringLuaAppCloudClientRobloxRealityNameModule
		},
		decline = {
			"Feature.CloudClient.Action.PlayWithoutRobloxReality",
			productName = FStringLuaAppCloudClientRobloxRealityNameModule
		}
	},
	CloudPlay = {
		title = "Feature.CloudClient.Heading.CloudPlayOffer",
		body = "Feature.CloudClient.Description.CloudPlayOffer",
		accept = "Feature.ExperienceDetails.PlayButtonText.Play",
		decline = "Feature.CloudClient.Action.PlayWithoutCloudPlay",
		features = {}
	}
}