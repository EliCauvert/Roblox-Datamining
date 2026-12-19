local CreateCompositionLayoutModule = require(script.Parent.createCompositionLayout)
local AppCompositionCompositionLayout = require(script:FindFirstAncestor("AppComposition").Parent.Host.hostScoped)("AppComposition.compositionLayout", function(p1)
	-- upvalues: CreateCompositionLayoutModule (copy)
	return {
		store = CreateCompositionLayoutModule(p1),
		dispose = function() end
	}
end)

return function()
	-- upvalues: AppCompositionCompositionLayout (copy)
	return AppCompositionCompositionLayout.get().store
end