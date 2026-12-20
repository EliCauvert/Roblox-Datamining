local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	local TModule = require(Parent.t)
	
	return {
		propInterface = {
			leading = TModule.optional(TModule.table),
			trailing = TModule.optional(TModule.table)
		}
	}
end