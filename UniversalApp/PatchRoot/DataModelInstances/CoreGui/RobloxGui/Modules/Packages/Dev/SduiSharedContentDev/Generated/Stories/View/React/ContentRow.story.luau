local SduiSharedContentDev = script:FindFirstAncestor("SduiSharedContentDev")
local Parent = SduiSharedContentDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local ContentRowModule = require(Parent.SduiSharedContent.Components.ContentRow)
local ContentRowSampleModule = require(SduiSharedContentDev.ContentRowSample)
local ContentRowVariantsModule = require(SduiSharedContentDev.Stories.ContentRowVariants)
local ReactResult = ContentRowModule.react()
local ContentRow = ComponentStoryModule({
	name = "ContentRow",
	summary = "ContentRow in each state its Variants file names.",
	sample = ContentRowSampleModule,
	variants = ContentRowVariantsModule
})

return {
	name = ContentRow.name,
	summary = ContentRow.summary,
	roact = TypedReactModule,
	controls = ContentRow.controls,
	story = function(p1)
		-- upvalues: ContentRow (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, ContentRow.apply(if p1 then p1.controls else nil).viewModel)
	end
}