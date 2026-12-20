local SduiCollectionsDev = script:FindFirstAncestor("SduiCollectionsDev")
local Parent = SduiCollectionsDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local SduiCollectionCarouselModule = require(Parent.SduiCollections.Components.SduiCollectionCarousel)
local SduiCollectionCarouselSampleModule = require(SduiCollectionsDev.SduiCollectionCarouselSample)
local SduiCollectionCarouselVariantsModule = require(SduiCollectionsDev.Stories.SduiCollectionCarouselVariants)
local ReactResult = SduiCollectionCarouselModule.react()
local SduiCollectionCarousel = ComponentStoryModule({
	name = "SduiCollectionCarousel",
	summary = "SduiCollectionCarousel in each state its Variants file names.",
	sample = SduiCollectionCarouselSampleModule,
	variants = SduiCollectionCarouselVariantsModule
})

return {
	name = SduiCollectionCarousel.name,
	summary = SduiCollectionCarousel.summary,
	roact = TypedReactModule,
	controls = SduiCollectionCarousel.controls,
	story = function(p1)
		-- upvalues: SduiCollectionCarousel (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = SduiCollectionCarousel.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}