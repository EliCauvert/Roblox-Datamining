local SduiCollectionsDev = script:FindFirstAncestor("SduiCollectionsDev")
local Parent = SduiCollectionsDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local FilterPillsCarouselModule = require(Parent.SduiCollections.Components.FilterPillsCarousel)
local FilterPillsCarouselSampleModule = require(SduiCollectionsDev.FilterPillsCarouselSample)
local FilterPillsCarouselVariantsModule = require(SduiCollectionsDev.Stories.FilterPillsCarouselVariants)
local ReactResult = FilterPillsCarouselModule.react()
local FilterPillsCarousel = ComponentStoryModule({
	name = "FilterPillsCarousel",
	summary = "FilterPillsCarousel in each state its Variants file names.",
	sample = FilterPillsCarouselSampleModule,
	variants = FilterPillsCarouselVariantsModule
})

return {
	name = FilterPillsCarousel.name,
	summary = FilterPillsCarousel.summary,
	roact = TypedReactModule,
	controls = FilterPillsCarousel.controls,
	story = function(p1)
		-- upvalues: FilterPillsCarousel (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = FilterPillsCarousel.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}