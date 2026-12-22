local GameFiltersDev = script:FindFirstAncestor("GameFiltersDev")
local Parent = GameFiltersDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local FilterMenuContentModule = require(Parent.GameFilters.Components.FilterMenuContent)
local FilterMenuContentSampleModule = require(GameFiltersDev.FilterMenuContentSample)
local FilterMenuContentVariantsModule = require(GameFiltersDev.Stories.FilterMenuContentVariants)
local ReactResult = FilterMenuContentModule.react()
local FilterMenuContent = ComponentStoryModule({
	name = "FilterMenuContent",
	summary = "FilterMenuContent in each state its Variants file names.",
	sample = FilterMenuContentSampleModule,
	variants = FilterMenuContentVariantsModule
})

return {
	name = FilterMenuContent.name,
	summary = FilterMenuContent.summary,
	roact = TypedReactModule,
	controls = FilterMenuContent.controls,
	story = function(p1)
		-- upvalues: FilterMenuContent (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = FilterMenuContent.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}