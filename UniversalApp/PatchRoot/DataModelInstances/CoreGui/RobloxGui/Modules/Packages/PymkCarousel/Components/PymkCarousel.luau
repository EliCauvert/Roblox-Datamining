local Components = script:FindFirstAncestor("Components")
local PymkCarousel = Components.PymkCarousel

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "PymkCarousel" }, {
	viewModel = require(PymkCarousel.PymkCarouselViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: PymkCarousel (copy)
			return require(PymkCarousel.View.React.PymkCarouselView)
		end
	}
})