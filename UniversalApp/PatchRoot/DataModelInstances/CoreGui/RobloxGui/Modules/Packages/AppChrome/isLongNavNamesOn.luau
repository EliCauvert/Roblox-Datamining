local _ = script:FindFirstAncestor("AppChrome").Parent
local ChromeExperimentsStateStoreModule = require(script.Parent.Generated.StateStores.ChromeExperimentsStateStore)

return function(p1)
	-- upvalues: ChromeExperimentsStateStoreModule (copy)
	return ChromeExperimentsStateStoreModule.get().getIsLongNavNamesEnabled(p1)
end