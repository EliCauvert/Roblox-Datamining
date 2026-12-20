local GameFiltersDev = script:FindFirstAncestor("GameFiltersDev")
local Parent = GameFiltersDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local FilterPillCarouselModule = require(Parent.GameFilters.Components.FilterPillCarousel)
local FilterPillCarouselSampleModule = require(GameFiltersDev.FilterPillCarouselSample)
local FilterPillCarouselVariantsModule = require(GameFiltersDev.Stories.FilterPillCarouselVariants)
local ReactResult = FilterPillCarouselModule.react()
local FilterPillCarousel = ComponentStoryModule({
	name = "FilterPillCarousel",
	summary = "FilterPillCarousel in each state its Variants file names.",
	sample = FilterPillCarouselSampleModule,
	variants = FilterPillCarouselVariantsModule
})

return {
	name = FilterPillCarousel.name,
	summary = FilterPillCarousel.summary,
	roact = TypedReactModule,
	controls = FilterPillCarousel.controls,
	story = function(p1)
		-- upvalues: FilterPillCarousel (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = FilterPillCarousel.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}