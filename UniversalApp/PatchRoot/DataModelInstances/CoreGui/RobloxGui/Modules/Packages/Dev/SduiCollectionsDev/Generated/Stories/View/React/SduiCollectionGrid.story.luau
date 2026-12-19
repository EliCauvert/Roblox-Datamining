local SduiCollectionsDev = script:FindFirstAncestor("SduiCollectionsDev")
local Parent = SduiCollectionsDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local SduiCollectionGridModule = require(Parent.SduiCollections.Components.SduiCollectionGrid)
local SduiCollectionGridSampleModule = require(SduiCollectionsDev.SduiCollectionGridSample)
local SduiCollectionGridVariantsModule = require(SduiCollectionsDev.Stories.SduiCollectionGridVariants)
local ReactResult = SduiCollectionGridModule.react()
local SduiCollectionGrid = ComponentStoryModule({
	name = "SduiCollectionGrid",
	summary = "SduiCollectionGrid in each state its Variants file names.",
	sample = SduiCollectionGridSampleModule,
	variants = SduiCollectionGridVariantsModule
})

return {
	name = SduiCollectionGrid.name,
	summary = SduiCollectionGrid.summary,
	roact = TypedReactModule,
	controls = SduiCollectionGrid.controls,
	story = function(p1)
		-- upvalues: SduiCollectionGrid (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = SduiCollectionGrid.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}