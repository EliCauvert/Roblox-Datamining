-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.6ms ]]

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local SignalsReactModule = require(Parent.SignalsReact)
local AdCampaignsModule = require(Parent.DataHydration.AdCampaigns)
local UseSignalStateFunction = SignalsReactModule.useSignalState

return function(p1)
	-- upvalues: AdCampaignsModule (copy), UseSignalStateFunction (copy)
	local AndFetchAdCampaigns = (p1 or AdCampaignsModule.getAdCampaignsStore(false)).getAndFetchAdCampaigns()
	
	return UseSignalStateFunction(AndFetchAdCampaigns.data), (UseSignalStateFunction(AndFetchAdCampaigns.status))
end