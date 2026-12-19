local Components = script:FindFirstAncestor("Components")
local FilterPillsCarousel = Components.FilterPillsCarousel

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "FilterPillsCarousel" }, {
	viewModel = require(FilterPillsCarousel.FilterPillsCarouselViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: FilterPillsCarousel (copy)
			return require(FilterPillsCarousel.View.React.FilterPillsCarouselView)
		end
	}
})