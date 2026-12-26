-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local AdCampaignEligibilityModule = require(script:FindFirstAncestor("BuildExperience").Parent.DataHydration.AdCampaignEligibility)

return function(p1)
	-- upvalues: AdCampaignEligibilityModule (copy)
	AdCampaignEligibilityModule.getAdCampaignEligibilityStore(false).fetchEligibility(p1)
end