local Components = script:FindFirstAncestor("Components")
local SduiCollectionCarousel = Components.SduiCollectionCarousel

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "SduiCollectionCarousel" }, {
	viewModel = require(SduiCollectionCarousel.ViewModel.SduiCollectionCarouselViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: SduiCollectionCarousel (copy)
			return require(SduiCollectionCarousel.View.React.SduiCollectionCarouselView)
		end
	}
})