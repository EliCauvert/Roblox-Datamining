local Components = script:FindFirstAncestor("Components")
local SduiVariableItemWidthCarousel = Components.SduiVariableItemWidthCarousel

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "SduiVariableItemWidthCarousel" }, {
	viewModel = require(SduiVariableItemWidthCarousel.SduiVariableItemWidthCarouselViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: SduiVariableItemWidthCarousel (copy)
			return require(SduiVariableItemWidthCarousel.View.React.SduiVariableItemWidthCarouselView)
		end
	}
})