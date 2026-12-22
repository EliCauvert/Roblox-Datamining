local GetInputStoreModule = require(script:FindFirstAncestor("Adaptivity").Parent.Adaptivity.Input.getInputStore)

return function()
	-- upvalues: GetInputStoreModule (copy)
	return GetInputStoreModule()
end