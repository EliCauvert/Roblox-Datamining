local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.SduiFoundation.Components.SduiDialog).definition,
			nested = { "bodyComponent" },
			inputs = require(Parent.SduiFoundation.Mappings.SduiDialog).inputs
		})
	}
end