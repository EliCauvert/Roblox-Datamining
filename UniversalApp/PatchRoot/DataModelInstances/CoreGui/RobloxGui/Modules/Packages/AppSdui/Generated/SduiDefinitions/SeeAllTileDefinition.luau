local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).viewMapping({
			inputs = require(Parent.SduiSharedContent.Mappings.SduiSeeAllTile).inputs
		})
	}
end