local SduiSharedContentDev = script:FindFirstAncestor("SduiSharedContentDev")
local Parent = SduiSharedContentDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local ShimmerTextModule = require(Parent.SduiSharedContent.Components.ShimmerText)
local ShimmerTextSampleModule = require(SduiSharedContentDev.ShimmerTextSample)
local ShimmerTextVariantsModule = require(SduiSharedContentDev.Stories.ShimmerTextVariants)
local ReactResult = ShimmerTextModule.react()
local ShimmerText = ComponentStoryModule({
	name = "ShimmerText",
	summary = "ShimmerText in each state its Variants file names.",
	sample = ShimmerTextSampleModule,
	variants = ShimmerTextVariantsModule
})

return {
	name = ShimmerText.name,
	summary = ShimmerText.summary,
	roact = TypedReactModule,
	controls = ShimmerText.controls,
	story = function(p1)
		-- upvalues: ShimmerText (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, ShimmerText.apply(if p1 then p1.controls else nil).viewModel)
	end
}