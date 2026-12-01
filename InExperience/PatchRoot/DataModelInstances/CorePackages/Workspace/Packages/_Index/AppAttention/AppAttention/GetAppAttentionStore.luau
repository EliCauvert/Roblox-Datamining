local CreateAppAttentionStoreModule = require(script.Parent.createAppAttentionStore)

return require(script:FindFirstAncestor("AppAttention").Parent.Signals).createComputed(function(_)
	-- upvalues: CreateAppAttentionStoreModule (copy)
	return CreateAppAttentionStoreModule()
end)