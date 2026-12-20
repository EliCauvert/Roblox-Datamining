local Parent = script:FindFirstAncestor("AppSdui").Parent

return function()
	-- upvalues: Parent (copy)
	return {
		mapping = require(Parent.SduiRenderer.createSduiNode).inputsMapping({
			component = require(Parent.SduiCollections.Components.FilterPillsCarousel).definition,
			estimatedListHeight = function(p1, p2)
				return p1.estimatedListHeight(p2)
			end,
			inputs = require(Parent.SduiCollections.Mappings.SduiFilterPillsCarousel).inputs
		})
	}
end