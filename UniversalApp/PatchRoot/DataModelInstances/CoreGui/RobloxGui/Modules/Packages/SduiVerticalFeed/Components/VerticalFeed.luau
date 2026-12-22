local Components = script:FindFirstAncestor("Components")
local VerticalFeed = Components.VerticalFeed

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "VerticalFeed" }, {
	viewModel = require(VerticalFeed.ViewModel.VerticalFeedViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: VerticalFeed (copy)
			return require(VerticalFeed.View.React.VerticalFeedView)
		end
	}
})