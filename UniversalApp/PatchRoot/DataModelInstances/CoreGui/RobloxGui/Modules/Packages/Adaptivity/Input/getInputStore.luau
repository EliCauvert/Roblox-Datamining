local CreateInputStoreModule = require(script.Parent.createInputStore)
local AdaptivityInputStore = require(script:FindFirstAncestor("Adaptivity").Parent.Host.hostScoped)("Adaptivity.inputStore", function(_)
	-- upvalues: CreateInputStoreModule (copy)
	local InputStoreModule = CreateInputStoreModule()
	
	return {
		store = InputStoreModule,
		dispose = InputStoreModule.destroy
	}
end)

return function()
	-- upvalues: AdaptivityInputStore (copy)
	return AdaptivityInputStore.get().store
end