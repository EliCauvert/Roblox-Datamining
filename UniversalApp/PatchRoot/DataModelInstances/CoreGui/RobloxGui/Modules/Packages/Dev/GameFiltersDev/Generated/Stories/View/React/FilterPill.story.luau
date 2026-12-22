local GameFiltersDev = script:FindFirstAncestor("GameFiltersDev")
local Parent = GameFiltersDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local FilterPillModule = require(Parent.GameFilters.Components.FilterPill)
local FilterPillSampleModule = require(GameFiltersDev.FilterPillSample)
local FilterPillVariantsModule = require(GameFiltersDev.Stories.FilterPillVariants)
local ReactResult = FilterPillModule.react()
local FilterPill = ComponentStoryModule({
	name = "FilterPill",
	summary = "FilterPill in each state its Variants file names.",
	sample = FilterPillSampleModule,
	variants = FilterPillVariantsModule
})

return {
	name = FilterPill.name,
	summary = FilterPill.summary,
	roact = TypedReactModule,
	controls = FilterPill.controls,
	story = function(p1)
		-- upvalues: FilterPill (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = FilterPill.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}