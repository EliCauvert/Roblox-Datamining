local SduiSharedContentDev = script:FindFirstAncestor("SduiSharedContentDev")
local Parent = SduiSharedContentDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local VerticalListWithImpressionsModule = require(Parent.SduiSharedContent.Components.VerticalListWithImpressions)
local VerticalListWithImpressionsSampleModule = require(SduiSharedContentDev.VerticalListWithImpressionsSample)
local VerticalListWithImpressionsVariantsModule = require(SduiSharedContentDev.Stories.VerticalListWithImpressionsVariants)
local ReactResult = VerticalListWithImpressionsModule.react()
local VerticalListWithImpressions = ComponentStoryModule({
	name = "VerticalListWithImpressions",
	summary = "VerticalListWithImpressions in each state its Variants file names.",
	sample = VerticalListWithImpressionsSampleModule,
	variants = VerticalListWithImpressionsVariantsModule
})

return {
	name = VerticalListWithImpressions.name,
	summary = VerticalListWithImpressions.summary,
	roact = TypedReactModule,
	controls = VerticalListWithImpressions.controls,
	story = function(p1)
		-- upvalues: VerticalListWithImpressions (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = VerticalListWithImpressions.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}