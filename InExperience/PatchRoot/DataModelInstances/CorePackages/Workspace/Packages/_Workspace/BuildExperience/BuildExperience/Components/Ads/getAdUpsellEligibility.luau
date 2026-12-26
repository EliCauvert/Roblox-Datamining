-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.9ms ]]

local AdCampaignEligibilityModule = require(script:FindFirstAncestor("BuildExperience").Parent.DataHydration.AdCampaignEligibility)
local AdCampaignEligibilityUtilsModule = require(script.Parent.adCampaignEligibilityUtils)
local Config = {
	isEligible = false,
	freePromotionsRemaining = 0,
	isResolved = true
}
local Config1 = {
	isEligible = false,
	freePromotionsRemaining = 0,
	isResolved = false
}

return function(p1, p2)
	-- upvalues: Config (copy), AdCampaignEligibilityModule (copy), Config1 (copy), AdCampaignEligibilityUtilsModule (copy)
	if p1 == nil or p1 == 0 then
		return Config
	end
	local AndFetchEligibility = (p2 or AdCampaignEligibilityModule.getAdCampaignEligibilityStore(false)).getAndFetchEligibility(p1)
	
	if AndFetchEligibility.status(false) == "Ready" then
		local DataResult = AndFetchEligibility.data(false)
		
		return if AdCampaignEligibilityUtilsModule.isEligibleForFreePromotion(DataResult) then {
			isEligible = true,
			isResolved = true,
			freePromotionsRemaining = AdCampaignEligibilityUtilsModule.freeCreditsRemaining(DataResult)
		} else Config
	else
		return Config1
	end
end