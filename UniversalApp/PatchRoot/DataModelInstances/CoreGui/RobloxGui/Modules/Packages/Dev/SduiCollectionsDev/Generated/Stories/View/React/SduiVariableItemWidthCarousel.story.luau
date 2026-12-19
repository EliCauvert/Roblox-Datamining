local SduiCollectionsDev = script:FindFirstAncestor("SduiCollectionsDev")
local Parent = SduiCollectionsDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local SduiVariableItemWidthCarouselModule = require(Parent.SduiCollections.Components.SduiVariableItemWidthCarousel)
local SduiVariableItemWidthCarouselSampleModule = require(SduiCollectionsDev.SduiVariableItemWidthCarouselSample)
local SduiVariableItemWidthCarouselVariantsModule = require(SduiCollectionsDev.Stories.SduiVariableItemWidthCarouselVariants)
local ReactResult = SduiVariableItemWidthCarouselModule.react()
local SduiVariableItemWidthCarousel = ComponentStoryModule({
	name = "SduiVariableItemWidthCarousel",
	summary = "SduiVariableItemWidthCarousel in each state its Variants file names.",
	sample = SduiVariableItemWidthCarouselSampleModule,
	variants = SduiVariableItemWidthCarouselVariantsModule
})

return {
	name = SduiVariableItemWidthCarousel.name,
	summary = SduiVariableItemWidthCarousel.summary,
	roact = TypedReactModule,
	controls = SduiVariableItemWidthCarousel.controls,
	story = function(p1)
		-- upvalues: SduiVariableItemWidthCarousel (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = SduiVariableItemWidthCarousel.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}