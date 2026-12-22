local TooltipDev = script:FindFirstAncestor("TooltipDev")
local Parent = TooltipDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local TooltipModule = require(Parent.Tooltip.Components.Tooltip)
local TooltipSampleModule = require(TooltipDev.TooltipSample)
local TooltipVariantsModule = require(TooltipDev.Stories.TooltipVariants)
local ReactResult = TooltipModule.react()
local Tooltip = ComponentStoryModule({
	name = "Tooltip",
	summary = "Tooltip in each state its Variants file names.",
	sample = TooltipSampleModule,
	variants = TooltipVariantsModule
})

return {
	name = Tooltip.name,
	summary = Tooltip.summary,
	roact = TypedReactModule,
	controls = Tooltip.controls,
	story = function(p1)
		-- upvalues: Tooltip (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = Tooltip.apply(if p1 then p1.controls else nil).viewModel,
			children = TypedReactModule.createElement("Frame")
		})
	end
}