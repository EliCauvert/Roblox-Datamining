local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	local TModule = require(Parent.t)
	
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).viewMapping({}),
		propInterface = {
			title = TModule.string,
			isRich = TModule.optional(TModule.boolean)
		}
	}
end