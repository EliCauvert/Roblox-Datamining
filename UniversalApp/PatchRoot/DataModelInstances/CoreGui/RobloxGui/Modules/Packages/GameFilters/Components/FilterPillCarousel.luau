local Components = script:FindFirstAncestor("Components")
local FilterPillCarousel = Components.FilterPillCarousel

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "FilterPillCarousel" }, {
	viewModel = require(FilterPillCarousel.FilterPillCarouselViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: FilterPillCarousel (copy)
			return require(FilterPillCarousel.View.React.FilterPillCarouselView)
		end
	}
})