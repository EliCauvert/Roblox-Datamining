local SduiCollectionsDev = script:FindFirstAncestor("SduiCollectionsDev")
local Parent = SduiCollectionsDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local OptionSelectorCollectionModule = require(Parent.SduiCollections.Components.OptionSelectorCollection)
local OptionSelectorCollectionSampleModule = require(SduiCollectionsDev.OptionSelectorCollectionSample)
local OptionSelectorCollectionVariantsModule = require(SduiCollectionsDev.Stories.OptionSelectorCollectionVariants)
local ReactResult = OptionSelectorCollectionModule.react()
local OptionSelectorCollection = ComponentStoryModule({
	name = "OptionSelectorCollection",
	summary = "OptionSelectorCollection in each state its Variants file names.",
	sample = OptionSelectorCollectionSampleModule,
	variants = OptionSelectorCollectionVariantsModule
})

return {
	name = OptionSelectorCollection.name,
	summary = OptionSelectorCollection.summary,
	roact = TypedReactModule,
	controls = OptionSelectorCollection.controls,
	story = function(p1)
		-- upvalues: OptionSelectorCollection (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = OptionSelectorCollection.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}