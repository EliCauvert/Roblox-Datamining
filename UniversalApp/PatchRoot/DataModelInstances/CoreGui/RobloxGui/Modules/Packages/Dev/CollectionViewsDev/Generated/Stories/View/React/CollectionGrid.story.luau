local CollectionViewsDev = script:FindFirstAncestor("CollectionViewsDev")
local Parent = CollectionViewsDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local CollectionGridModule = require(Parent.CollectionViews.Components.CollectionGrid)
local CollectionGridSampleModule = require(CollectionViewsDev.CollectionGridSample)
local CollectionGridVariantsModule = require(CollectionViewsDev.Stories.CollectionGridVariants)
local ReactResult = CollectionGridModule.react()
local CollectionGrid = ComponentStoryModule({
	name = "CollectionGrid",
	summary = "CollectionGrid in each state its Variants file names.",
	sample = CollectionGridSampleModule,
	variants = CollectionGridVariantsModule
})

return {
	name = CollectionGrid.name,
	summary = CollectionGrid.summary,
	roact = TypedReactModule,
	controls = CollectionGrid.controls,
	story = function(p1)
		-- upvalues: CollectionGrid (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = CollectionGrid.apply(if p1 then p1.controls else nil).viewModel,
			renderRow = function()
				-- upvalues: TypedReactModule (upval)
				return TypedReactModule.createElement("Frame")
			end
		})
	end
}