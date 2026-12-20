local SduiSharedContentDev = script:FindFirstAncestor("SduiSharedContentDev")
local Parent = SduiSharedContentDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local LinkTextModule = require(Parent.SduiSharedContent.Components.LinkText)
local LinkTextSampleModule = require(SduiSharedContentDev.LinkTextSample)
local LinkTextVariantsModule = require(SduiSharedContentDev.Stories.LinkTextVariants)
local ReactResult = LinkTextModule.react()
local LinkText = ComponentStoryModule({
	name = "LinkText",
	summary = "LinkText in each state its Variants file names.",
	sample = LinkTextSampleModule,
	variants = LinkTextVariantsModule
})

return {
	name = LinkText.name,
	summary = LinkText.summary,
	roact = TypedReactModule,
	controls = LinkText.controls,
	story = function(p1)
		-- upvalues: LinkText (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, LinkText.apply(if p1 then p1.controls else nil).viewModel)
	end
}