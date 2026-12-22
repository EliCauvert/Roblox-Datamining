local SearchConfirmStateStoreModule = require(script.Parent.Generated.StateStores.SearchConfirmStateStore)

return function()
	-- upvalues: SearchConfirmStateStoreModule (copy)
	local Hosts = SearchConfirmStateStoreModule.get().getHosts(false)
	
	return Hosts[#Hosts]
end