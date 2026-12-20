local SduiCollectionsDev = script:FindFirstAncestor("SduiCollectionsDev")
local Parent = SduiCollectionsDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local CollectionCarouselPlaceholderModule = require(Parent.SduiCollections.Components.CollectionCarouselPlaceholder)
local CollectionCarouselPlaceholderSampleModule = require(SduiCollectionsDev.CollectionCarouselPlaceholderSample)
local CollectionCarouselPlaceholderVariantsModule = require(SduiCollectionsDev.Stories.CollectionCarouselPlaceholderVariants)
local ReactResult = CollectionCarouselPlaceholderModule.react()
local CollectionCarouselPlaceholder = ComponentStoryModule({
	name = "CollectionCarouselPlaceholder",
	summary = "CollectionCarouselPlaceholder in each state its Variants file names.",
	sample = CollectionCarouselPlaceholderSampleModule,
	variants = CollectionCarouselPlaceholderVariantsModule
})

return {
	name = CollectionCarouselPlaceholder.name,
	summary = CollectionCarouselPlaceholder.summary,
	roact = TypedReactModule,
	controls = CollectionCarouselPlaceholder.controls,
	story = function(p1)
		-- upvalues: CollectionCarouselPlaceholder (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = CollectionCarouselPlaceholder.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}