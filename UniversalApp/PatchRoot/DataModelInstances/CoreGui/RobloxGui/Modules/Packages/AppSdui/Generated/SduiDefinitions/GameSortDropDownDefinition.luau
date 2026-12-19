local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.DiscoverySdui.Components.GameSortDropDown).definition,
			estimatedListHeight = function(p1, p2)
				return p1.estimatedListHeight(p2)
			end,
			inputs = require(Parent.DiscoverySdui.Mappings.SduiGameSortDropDown).inputs
		})
	}
end