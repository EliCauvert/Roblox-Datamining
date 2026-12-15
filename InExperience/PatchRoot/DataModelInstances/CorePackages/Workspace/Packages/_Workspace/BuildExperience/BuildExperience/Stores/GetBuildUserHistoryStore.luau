local CreateBuildUserHistoryStoreModule = require(script.createBuildUserHistoryStore)

return require(script:FindFirstAncestor("BuildExperience").Parent.Signals).createComputed(function()
	-- upvalues: CreateBuildUserHistoryStoreModule (copy)
	return CreateBuildUserHistoryStoreModule()
end)