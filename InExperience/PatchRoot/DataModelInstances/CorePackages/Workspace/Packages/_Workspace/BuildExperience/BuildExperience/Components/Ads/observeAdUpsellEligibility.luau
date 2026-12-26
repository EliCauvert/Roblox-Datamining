-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local SignalsModule = require(Parent.Signals)
local AdCampaignEligibilityModule = require(Parent.DataHydration.AdCampaignEligibility)

return function(p1, Callback, p2)
	-- upvalues: AdCampaignEligibilityModule (copy), SignalsModule (copy)
	local AndFetchEligibility = (p2 or AdCampaignEligibilityModule.getAdCampaignEligibilityStore(false)).getAndFetchEligibility(p1)
	
	return SignalsModule.createEffect(function(p3)
		-- upvalues: AndFetchEligibility (copy), Callback (copy)
		AndFetchEligibility.data(p3)
		AndFetchEligibility.status(p3)
		Callback()
	end)
end