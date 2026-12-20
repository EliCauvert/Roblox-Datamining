local CollectionViewsDev = script:FindFirstAncestor("CollectionViewsDev")
local Parent = CollectionViewsDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local CollectionCarouselModule = require(Parent.CollectionViews.Components.CollectionCarousel)
local CollectionCarouselSampleModule = require(CollectionViewsDev.CollectionCarouselSample)
local CollectionCarouselVariantsModule = require(CollectionViewsDev.Stories.CollectionCarouselVariants)
local ReactResult = CollectionCarouselModule.react()
local CollectionCarousel = ComponentStoryModule({
	name = "CollectionCarousel",
	summary = "CollectionCarousel in each state its Variants file names.",
	sample = CollectionCarouselSampleModule,
	variants = CollectionCarouselVariantsModule
})

return {
	name = CollectionCarousel.name,
	summary = CollectionCarousel.summary,
	roact = TypedReactModule,
	controls = CollectionCarousel.controls,
	story = function(p1)
		-- upvalues: CollectionCarousel (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = CollectionCarousel.apply(if p1 then p1.controls else nil).viewModel,
			headerComponent = TypedReactModule.createElement("Frame"),
			renderRecord = function()
				-- upvalues: TypedReactModule (upval)
				return TypedReactModule.createElement("Frame"), "key"
			end
		})
	end
}