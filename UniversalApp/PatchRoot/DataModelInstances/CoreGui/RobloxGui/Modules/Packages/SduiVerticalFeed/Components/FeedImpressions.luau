local Components = script:FindFirstAncestor("Components")
local FeedImpressions = Components.FeedImpressions

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "FeedImpressions" }, {
	viewModel = require(FeedImpressions.FeedImpressionsViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: FeedImpressions (copy)
			return require(FeedImpressions.View.React.FeedImpressionsView)
		end
	}
})