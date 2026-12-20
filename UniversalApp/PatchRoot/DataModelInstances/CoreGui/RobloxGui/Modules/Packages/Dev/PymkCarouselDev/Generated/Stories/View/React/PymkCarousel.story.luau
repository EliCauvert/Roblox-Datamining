local PymkCarouselDev = script:FindFirstAncestor("PymkCarouselDev")
local Parent = PymkCarouselDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local PymkCarouselModule = require(Parent.PymkCarousel.Components.PymkCarousel)
local PymkCarouselSampleModule = require(PymkCarouselDev.PymkCarouselSample)
local PymkCarouselVariantsModule = require(PymkCarouselDev.Stories.PymkCarouselVariants)
local ReactResult = PymkCarouselModule.react()
local PymkCarousel = ComponentStoryModule({
	name = "PymkCarousel",
	summary = "PymkCarousel in each state its Variants file names.",
	sample = PymkCarouselSampleModule,
	variants = PymkCarouselVariantsModule
})

return {
	name = PymkCarousel.name,
	summary = PymkCarousel.summary,
	roact = TypedReactModule,
	controls = PymkCarousel.controls,
	story = function(p1)
		-- upvalues: PymkCarousel (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = PymkCarousel.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}