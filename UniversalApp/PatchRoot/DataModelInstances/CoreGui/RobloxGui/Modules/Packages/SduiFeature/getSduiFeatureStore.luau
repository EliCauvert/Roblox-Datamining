local Parent = script:FindFirstAncestor("SduiFeature").Parent
local CreateQueryStoreModule = require(Parent.Data.createQueryStore)
local SduiFeatureStore = require(Parent.Host.hostScoped)("SduiFeature.store", function(p1)
	-- upvalues: CreateQueryStoreModule (copy)
	return CreateQueryStoreModule(p1)
end)

return function()
	-- upvalues: SduiFeatureStore (copy)
	return SduiFeatureStore.get()
end