local TooltipDev = script:FindFirstAncestor("TooltipDev")
local Parent = TooltipDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local TooltipContentModule = require(Parent.Tooltip.Components.TooltipContent)
local TooltipContentSampleModule = require(TooltipDev.TooltipContentSample)
local TooltipContentVariantsModule = require(TooltipDev.Stories.TooltipContentVariants)
local ReactResult = TooltipContentModule.react()
local TooltipContent = ComponentStoryModule({
	name = "TooltipContent",
	summary = "TooltipContent in each state its Variants file names.",
	sample = TooltipContentSampleModule,
	variants = TooltipContentVariantsModule
})

return {
	name = TooltipContent.name,
	summary = TooltipContent.summary,
	roact = TypedReactModule,
	controls = TooltipContent.controls,
	story = function(p1)
		-- upvalues: TooltipContent (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = TooltipContent.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}