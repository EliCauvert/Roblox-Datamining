local SduiSharedContentDev = script:FindFirstAncestor("SduiSharedContentDev")
local Parent = SduiSharedContentDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local PlaceholderWrapperModule = require(Parent.SduiSharedContent.Components.PlaceholderWrapper)
local PlaceholderWrapperSampleModule = require(SduiSharedContentDev.PlaceholderWrapperSample)
local PlaceholderWrapperVariantsModule = require(SduiSharedContentDev.Stories.PlaceholderWrapperVariants)
local ReactResult = PlaceholderWrapperModule.react()
local PlaceholderWrapper = ComponentStoryModule({
	name = "PlaceholderWrapper",
	summary = "PlaceholderWrapper in each state its Variants file names.",
	sample = PlaceholderWrapperSampleModule,
	variants = PlaceholderWrapperVariantsModule
})

return {
	name = PlaceholderWrapper.name,
	summary = PlaceholderWrapper.summary,
	roact = TypedReactModule,
	controls = PlaceholderWrapper.controls,
	story = function(p1)
		-- upvalues: PlaceholderWrapper (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = PlaceholderWrapper.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}