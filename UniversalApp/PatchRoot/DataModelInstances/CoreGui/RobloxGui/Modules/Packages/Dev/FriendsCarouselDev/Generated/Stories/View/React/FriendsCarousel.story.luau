local FriendsCarouselDev = script:FindFirstAncestor("FriendsCarouselDev")
local Parent = FriendsCarouselDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local FriendsCarouselModule = require(Parent.FriendsCarousel.Components.FriendsCarousel)
local FriendsCarouselSampleModule = require(FriendsCarouselDev.FriendsCarouselSample)
local FriendsCarouselVariantsModule = require(FriendsCarouselDev.Stories.FriendsCarouselVariants)
local ReactResult = FriendsCarouselModule.react()
local FriendsCarousel = ComponentStoryModule({
	name = "FriendsCarousel",
	summary = "FriendsCarousel in each state its Variants file names.",
	sample = FriendsCarouselSampleModule,
	variants = FriendsCarouselVariantsModule
})

return {
	name = FriendsCarousel.name,
	summary = FriendsCarousel.summary,
	roact = TypedReactModule,
	controls = FriendsCarousel.controls,
	story = function(p1)
		-- upvalues: FriendsCarousel (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = FriendsCarousel.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}