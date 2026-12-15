local CreateBuildGameCardsStoreModule = require(script.Parent.createBuildGameCardsStore)

return require(script:FindFirstAncestor("DataHydration").Parent.Signals).createComputed(function()
	-- upvalues: CreateBuildGameCardsStoreModule (copy)
	return CreateBuildGameCardsStoreModule()
end)