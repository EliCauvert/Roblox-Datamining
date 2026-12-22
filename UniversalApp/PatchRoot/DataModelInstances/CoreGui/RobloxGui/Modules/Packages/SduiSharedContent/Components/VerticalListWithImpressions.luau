local Components = script:FindFirstAncestor("Components")
local VerticalListWithImpressions = Components.VerticalListWithImpressions

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "VerticalListWithImpressions" }, {
	viewModel = require(VerticalListWithImpressions.VerticalListWithImpressionsViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: VerticalListWithImpressions (copy)
			return require(VerticalListWithImpressions.View.React.VerticalListWithImpressionsView)
		end
	}
})