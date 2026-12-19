local SduiCollectionsDev = script:FindFirstAncestor("SduiCollectionsDev")
local Parent = SduiCollectionsDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local SingleItemCollectionModule = require(Parent.SduiCollections.Components.SingleItemCollection)
local SingleItemCollectionSampleModule = require(SduiCollectionsDev.SingleItemCollectionSample)
local SingleItemCollectionVariantsModule = require(SduiCollectionsDev.Stories.SingleItemCollectionVariants)
local ReactResult = SingleItemCollectionModule.react()
local SingleItemCollection = ComponentStoryModule({
	name = "SingleItemCollection",
	summary = "SingleItemCollection in each state its Variants file names.",
	sample = SingleItemCollectionSampleModule,
	variants = SingleItemCollectionVariantsModule
})

return {
	name = SingleItemCollection.name,
	summary = SingleItemCollection.summary,
	roact = TypedReactModule,
	controls = SingleItemCollection.controls,
	story = function(p1)
		-- upvalues: SingleItemCollection (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = SingleItemCollection.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}