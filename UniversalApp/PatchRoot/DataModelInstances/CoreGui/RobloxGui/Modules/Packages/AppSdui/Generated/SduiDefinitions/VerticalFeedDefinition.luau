local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.SduiVerticalFeed.Components.VerticalFeed).definition,
			inputs = require(Parent.SduiVerticalFeed.Mappings.SduiVerticalFeed).inputs
		})
	}
end