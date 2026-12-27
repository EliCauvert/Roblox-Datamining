local CreatePinnedOutfitStoreModule = require(script.Parent.createPinnedOutfitStore)

return require(script:FindFirstAncestor("DataHydration").Parent.Signals).createComputed(function()
	-- upvalues: CreatePinnedOutfitStoreModule (copy)
	return CreatePinnedOutfitStoreModule()
end)