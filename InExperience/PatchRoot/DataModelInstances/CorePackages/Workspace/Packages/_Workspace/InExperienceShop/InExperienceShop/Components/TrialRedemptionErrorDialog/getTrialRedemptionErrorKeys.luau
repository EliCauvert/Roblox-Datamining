-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Config = {
	title = "Feature.InExperienceShop.GenericTransactionErrorTitle",
	body = "Feature.InExperienceShop.GenericTransactionErrorBody"
}
local GamePassConfig = {
	ActiveFreeTrialExists = {
		title = "Feature.InExperienceShop.Description.ActiveFreeTrialExistsTitle",
		body = "Feature.InExperienceShop.Description.ActiveFreeTrialExistsBody"
	},
	GamePassAlreadyOwned = {
		title = "Feature.InExperienceShop.Description.GamePassAlreadyOwnedTitle",
		body = "Feature.InExperienceShop.Description.GamePassAlreadyOwnedBody"
	},
	FreeTrialAlreadyRedeemed = {
		title = "Feature.InExperienceShop.Description.FreeTrialAlreadyRedeemedTitle",
		body = "Feature.InExperienceShop.Description.FreeTrialAlreadyRedeemedBody"
	},
	GamePassTrialNotEnabled = {
		title = "Feature.InExperienceShop.Description.GamePassTrialNotEnabledTitle",
		body = "Feature.InExperienceShop.Description.GamePassTrialNotEnabledBody"
	},
	GamePassNotPurchasable = {
		title = "Feature.InExperienceShop.Description.GamePassNotPurchasableTitle",
		body = "Feature.InExperienceShop.Description.GamePassNotPurchasableBody"
	},
	GamePassNotInUniverse = {
		title = "Feature.InExperienceShop.Description.GamePassNotInUniverseTitle",
		body = "Feature.InExperienceShop.Description.GamePassNotInUniverseBody"
	}
}

return function(p1)
	-- upvalues: Config (copy), GamePassConfig (copy)
	return if p1 == nil then Config else GamePassConfig[p1] or Config
end