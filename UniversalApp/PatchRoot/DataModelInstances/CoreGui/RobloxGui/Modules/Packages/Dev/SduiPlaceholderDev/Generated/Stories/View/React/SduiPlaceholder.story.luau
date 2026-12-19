local SduiPlaceholderDev = script:FindFirstAncestor("SduiPlaceholderDev")
local Parent = SduiPlaceholderDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local SduiPlaceholderModule = require(Parent.SduiPlaceholder.Components.SduiPlaceholder)
local SduiPlaceholderSampleModule = require(SduiPlaceholderDev.SduiPlaceholderSample)
local SduiPlaceholderVariantsModule = require(SduiPlaceholderDev.Stories.SduiPlaceholderVariants)
local ReactResult = SduiPlaceholderModule.react()
local SduiPlaceholder = ComponentStoryModule({
	name = "SduiPlaceholder",
	summary = "SduiPlaceholder in each state its Variants file names.",
	sample = SduiPlaceholderSampleModule,
	variants = SduiPlaceholderVariantsModule
})

return {
	name = SduiPlaceholder.name,
	summary = SduiPlaceholder.summary,
	roact = TypedReactModule,
	controls = SduiPlaceholder.controls,
	story = function(p1)
		-- upvalues: SduiPlaceholder (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, SduiPlaceholder.apply(if p1 then p1.controls else nil).viewModel)
	end
}