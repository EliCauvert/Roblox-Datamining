local SduiSharedContentDev = script:FindFirstAncestor("SduiSharedContentDev")
local Parent = SduiSharedContentDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local ListRootModule = require(Parent.SduiSharedContent.Components.ListRoot)
local ListRootSampleModule = require(SduiSharedContentDev.ListRootSample)
local ListRootVariantsModule = require(SduiSharedContentDev.Stories.ListRootVariants)
local ReactResult = ListRootModule.react()
local ListRoot = ComponentStoryModule({
	name = "ListRoot",
	summary = "ListRoot in each state its Variants file names.",
	sample = ListRootSampleModule,
	variants = ListRootVariantsModule
})

return {
	name = ListRoot.name,
	summary = ListRoot.summary,
	roact = TypedReactModule,
	controls = ListRoot.controls,
	story = function(p1)
		-- upvalues: ListRoot (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = ListRoot.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}