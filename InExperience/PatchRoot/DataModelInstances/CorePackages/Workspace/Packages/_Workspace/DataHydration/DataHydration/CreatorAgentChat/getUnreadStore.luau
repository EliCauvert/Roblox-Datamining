-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 0.4ms ]]

local SignalsModule = require(script:FindFirstAncestor("DataHydration").Parent.Signals)
local CreateUnreadStoreModule = require(script.Parent.createUnreadStore)
local GetCreatorAgentChatStoreModule = require(script.Parent.getCreatorAgentChatStore)

return SignalsModule.createComputed(function()
	-- upvalues: CreateUnreadStoreModule (copy), GetCreatorAgentChatStoreModule (copy)
	return CreateUnreadStoreModule(GetCreatorAgentChatStoreModule(false))
end)