local Components = script:FindFirstAncestor("Components")
local CollectionCarouselPlaceholder = Components.CollectionCarouselPlaceholder

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "CollectionCarouselPlaceholder" }, {
	viewModel = require(CollectionCarouselPlaceholder.CollectionCarouselPlaceholderViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: CollectionCarouselPlaceholder (copy)
			return require(CollectionCarouselPlaceholder.View.React.CollectionCarouselPlaceholderView)
		end
	}
})