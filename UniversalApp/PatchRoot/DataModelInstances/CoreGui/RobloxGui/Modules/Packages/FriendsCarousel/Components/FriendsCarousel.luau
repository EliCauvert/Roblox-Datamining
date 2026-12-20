local Components = script:FindFirstAncestor("Components")
local FriendsCarousel = Components.FriendsCarousel

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "FriendsCarousel" }, {
	viewModel = require(FriendsCarousel.FriendsCarouselViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: FriendsCarousel (copy)
			return require(FriendsCarousel.View.React.FriendsCarouselView)
		end
	}
})