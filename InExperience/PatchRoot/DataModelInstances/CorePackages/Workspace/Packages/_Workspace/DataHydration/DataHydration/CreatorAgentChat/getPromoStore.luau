local CreatePromoStoreModule = require(script.Parent.createPromoStore)
local GetCreatorAgentChatStoreModule = require(script.Parent.getCreatorAgentChatStore)

return require(script:FindFirstAncestor("DataHydration").Parent.Signals).createComputed(function()
	-- upvalues: CreatePromoStoreModule (copy), GetCreatorAgentChatStoreModule (copy)
	return CreatePromoStoreModule(GetCreatorAgentChatStoreModule(false))
end)