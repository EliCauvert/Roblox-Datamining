local CreateBuildContentRatingStoreModule = require(script.Parent.createBuildContentRatingStore)

return require(script:FindFirstAncestor("DataHydration").Parent.Signals).createComputed(function()
	-- upvalues: CreateBuildContentRatingStoreModule (copy)
	return CreateBuildContentRatingStoreModule()
end)