local Components = script:FindFirstAncestor("Components")
local VariableItemWidthCarousel = Components.VariableItemWidthCarousel
local v1 = require(Components.Parent.Parent.PageRuntime.defineGenericComponent)({ name = "VariableItemWidthCarousel" }, {
	viewModel = require(VariableItemWidthCarousel.VariableItemWidthCarouselViewModel),
	view = {
		react = function()
			-- upvalues: VariableItemWidthCarousel (copy)
			return require(VariableItemWidthCarousel.View.React.VariableItemWidthCarouselView)
		end
	}
})

return {
	definition = function()
		-- upvalues: v1 (copy)
		return v1.definition
	end,
	react = function()
		-- upvalues: v1 (copy)
		return (v1.react())
	end
}