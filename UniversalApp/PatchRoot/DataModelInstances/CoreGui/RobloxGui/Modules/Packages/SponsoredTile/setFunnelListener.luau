local FunnelStateStoreModule = require(script.Parent.Generated.StateStores.FunnelStateStore)

return function(p1)
	-- upvalues: FunnelStateStoreModule (copy)
	FunnelStateStoreModule.get().setListener(p1)
end