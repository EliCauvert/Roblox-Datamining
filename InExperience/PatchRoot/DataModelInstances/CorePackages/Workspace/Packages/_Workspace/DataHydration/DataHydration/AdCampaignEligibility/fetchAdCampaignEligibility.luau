-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local DataHydration = script:FindFirstAncestor("DataHydration")
local HttpClientModule = require(DataHydration.Parent.HttpClient)
local CreatorAgentChatModule = require(DataHydration.CreatorAgentChat)
local _ = require(script.Parent.AdCampaignEligibilityStoreTypes)

return function(UniverseId)
	-- upvalues: CreatorAgentChatModule (copy), HttpClientModule (copy)
	return HttpClientModule.asPromise(CreatorAgentChatModule.getCreatorAgentChatStore(false).adCampaignEligibility({ universeId = UniverseId }))
end