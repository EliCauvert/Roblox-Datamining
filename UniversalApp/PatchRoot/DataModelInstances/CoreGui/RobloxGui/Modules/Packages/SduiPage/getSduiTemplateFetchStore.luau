local Parent = script:FindFirstAncestor("SduiPage").Parent
local CreateQueryStoreModule = require(Parent.Data.createQueryStore)
local SduiPageTemplateFetchStore = require(Parent.Host.hostScoped)("SduiPage.templateFetchStore", function(p1)
	-- upvalues: CreateQueryStoreModule (copy)
	return CreateQueryStoreModule(p1)
end)

return function()
	-- upvalues: SduiPageTemplateFetchStore (copy)
	return SduiPageTemplateFetchStore.get()
end