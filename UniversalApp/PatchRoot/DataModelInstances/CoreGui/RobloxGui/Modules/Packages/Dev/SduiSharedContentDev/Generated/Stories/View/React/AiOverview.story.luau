local SduiSharedContentDev = script:FindFirstAncestor("SduiSharedContentDev")
local Parent = SduiSharedContentDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local AiOverviewModule = require(Parent.SduiSharedContent.Components.AiOverview)
local AiOverviewSampleModule = require(SduiSharedContentDev.AiOverviewSample)
local AiOverviewVariantsModule = require(SduiSharedContentDev.Stories.AiOverviewVariants)
local ReactResult = AiOverviewModule.react()
local AiOverview = ComponentStoryModule({
	name = "AiOverview",
	summary = "AiOverview in each state its Variants file names.",
	sample = AiOverviewSampleModule,
	variants = AiOverviewVariantsModule
})

return {
	name = AiOverview.name,
	summary = AiOverview.summary,
	roact = TypedReactModule,
	controls = AiOverview.controls,
	story = function(p1)
		-- upvalues: AiOverview (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = AiOverview.apply(if p1 then p1.controls else nil).viewModel,
			content = TypedReactModule.createElement("Frame"),
			descriptionComponent = TypedReactModule.createElement("Frame"),
			footer = TypedReactModule.createElement("Frame"),
			titleComponent = TypedReactModule.createElement("Frame")
		})
	end
}