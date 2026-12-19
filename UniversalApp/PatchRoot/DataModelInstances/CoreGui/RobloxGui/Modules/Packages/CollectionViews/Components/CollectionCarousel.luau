local Components = script:FindFirstAncestor("Components")
local CollectionCarousel = Components.CollectionCarousel
local v1 = require(Components.Parent.Parent.PageRuntime.defineGenericComponent)({ name = "CollectionCarousel" }, {
	viewModel = require(CollectionCarousel.CollectionCarouselViewModel),
	view = {
		react = function()
			-- upvalues: CollectionCarousel (copy)
			return require(CollectionCarousel.View.React.CollectionCarouselView)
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