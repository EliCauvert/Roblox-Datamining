local SduiSharedContentDev = script:FindFirstAncestor("SduiSharedContentDev")
local Parent = SduiSharedContentDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local ActionBarModule = require(Parent.SduiSharedContent.Components.ActionBar)
local ActionBarSampleModule = require(SduiSharedContentDev.ActionBarSample)
local ActionBarVariantsModule = require(SduiSharedContentDev.Stories.ActionBarVariants)
local ReactResult = ActionBarModule.react()
local ActionBar = ComponentStoryModule({
	name = "ActionBar",
	summary = "ActionBar in each state its Variants file names.",
	sample = ActionBarSampleModule,
	variants = ActionBarVariantsModule
})

return {
	name = ActionBar.name,
	summary = ActionBar.summary,
	roact = TypedReactModule,
	controls = ActionBar.controls,
	story = function(p1)
		-- upvalues: ActionBar (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = ActionBar.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}