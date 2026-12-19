local CollectionViewsDev = script:FindFirstAncestor("CollectionViewsDev")
local Parent = CollectionViewsDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local VariableItemWidthCarouselModule = require(Parent.CollectionViews.Components.VariableItemWidthCarousel)
local VariableItemWidthCarouselSampleModule = require(CollectionViewsDev.VariableItemWidthCarouselSample)
local VariableItemWidthCarouselVariantsModule = require(CollectionViewsDev.Stories.VariableItemWidthCarouselVariants)
local ReactResult = VariableItemWidthCarouselModule.react()
local VariableItemWidthCarousel = ComponentStoryModule({
	name = "VariableItemWidthCarousel",
	summary = "VariableItemWidthCarousel in each state its Variants file names.",
	sample = VariableItemWidthCarouselSampleModule,
	variants = VariableItemWidthCarouselVariantsModule
})

return {
	name = VariableItemWidthCarousel.name,
	summary = VariableItemWidthCarousel.summary,
	roact = TypedReactModule,
	controls = VariableItemWidthCarousel.controls,
	story = function(p1)
		-- upvalues: VariableItemWidthCarousel (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = VariableItemWidthCarousel.apply(if p1 then p1.controls else nil).viewModel,
			headerComponent = TypedReactModule.createElement("Frame"),
			renderRecord = function()
				-- upvalues: TypedReactModule (upval)
				return TypedReactModule.createElement("Frame"), "key"
			end
		})
	end
}