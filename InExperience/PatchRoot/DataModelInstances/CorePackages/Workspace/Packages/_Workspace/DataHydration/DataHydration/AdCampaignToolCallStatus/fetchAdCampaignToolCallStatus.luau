-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.5ms ]]

local Parent = script:FindFirstAncestor("DataHydration").Parent
local HttpClientModule = require(Parent.HttpClient)
local CreatorAgentChatModule = require(Parent.DataHydration.CreatorAgentChat)
local _ = require(script.Parent.AdCampaignToolCallStatusStoreTypes)

return function(ToolCallId, _)
	-- upvalues: CreatorAgentChatModule (copy), HttpClientModule (copy)
	return HttpClientModule.asPromise(CreatorAgentChatModule.getCreatorAgentChatStore(false).adCampaignToolCallStatus({ toolCallId = ToolCallId }))
end