local SduiSharedContentDev = script:FindFirstAncestor("SduiSharedContentDev")
local Parent = SduiSharedContentDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local RevealTextModule = require(Parent.SduiSharedContent.Components.RevealText)
local RevealTextSampleModule = require(SduiSharedContentDev.RevealTextSample)
local RevealTextVariantsModule = require(SduiSharedContentDev.Stories.RevealTextVariants)
local ReactResult = RevealTextModule.react()
local RevealText = ComponentStoryModule({
	name = "RevealText",
	summary = "RevealText in each state its Variants file names.",
	sample = RevealTextSampleModule,
	variants = RevealTextVariantsModule
})

return {
	name = RevealText.name,
	summary = RevealText.summary,
	roact = TypedReactModule,
	controls = RevealText.controls,
	story = function(p1)
		-- upvalues: RevealText (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = RevealText.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}