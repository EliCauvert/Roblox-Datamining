local Components = script:FindFirstAncestor("Components")
local StickyFeedItems = Components.StickyFeedItems

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "StickyFeedItems" }, {
	viewModel = require(StickyFeedItems.StickyFeedItemsViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: StickyFeedItems (copy)
			return require(StickyFeedItems.View.React.StickyFeedItemsView)
		end
	}
})