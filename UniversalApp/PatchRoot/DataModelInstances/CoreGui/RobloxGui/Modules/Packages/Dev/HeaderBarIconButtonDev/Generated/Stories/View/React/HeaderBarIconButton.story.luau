local HeaderBarIconButtonDev = script:FindFirstAncestor("HeaderBarIconButtonDev")
local Parent = HeaderBarIconButtonDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local HeaderBarIconButtonModule = require(Parent.HeaderBarIconButton.Components.HeaderBarIconButton)
local HeaderBarIconButtonSampleModule = require(HeaderBarIconButtonDev.HeaderBarIconButtonSample)
local HeaderBarIconButtonVariantsModule = require(HeaderBarIconButtonDev.Stories.HeaderBarIconButtonVariants)
local ReactResult = HeaderBarIconButtonModule.react()
local HeaderBarIconButton = ComponentStoryModule({
	name = "HeaderBarIconButton",
	summary = "HeaderBarIconButton in each state its Variants file names.",
	sample = HeaderBarIconButtonSampleModule,
	variants = HeaderBarIconButtonVariantsModule
})

return {
	name = HeaderBarIconButton.name,
	summary = HeaderBarIconButton.summary,
	roact = TypedReactModule,
	controls = HeaderBarIconButton.controls,
	story = function(p1)
		-- upvalues: HeaderBarIconButton (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, HeaderBarIconButton.apply(if p1 then p1.controls else nil).viewModel)
	end
}