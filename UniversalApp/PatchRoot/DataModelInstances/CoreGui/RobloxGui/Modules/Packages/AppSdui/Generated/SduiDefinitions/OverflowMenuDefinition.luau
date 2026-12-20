local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.OverflowMenu.Components.OverflowMenu).definition,
			inputs = require(Parent.SduiSharedContent.Mappings.SduiOverflowMenu).inputs
		})
	}
end