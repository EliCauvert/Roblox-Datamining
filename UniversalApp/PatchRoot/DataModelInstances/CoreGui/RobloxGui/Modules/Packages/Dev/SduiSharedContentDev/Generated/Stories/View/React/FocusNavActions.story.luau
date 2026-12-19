local SduiSharedContentDev = script:FindFirstAncestor("SduiSharedContentDev")
local Parent = SduiSharedContentDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local FocusNavActionsModule = require(Parent.SduiSharedContent.Components.FocusNavActions)
local FocusNavActionsSampleModule = require(SduiSharedContentDev.FocusNavActionsSample)
local FocusNavActionsVariantsModule = require(SduiSharedContentDev.Stories.FocusNavActionsVariants)
local ReactResult = FocusNavActionsModule.react()
local FocusNavActions = ComponentStoryModule({
	name = "FocusNavActions",
	summary = "FocusNavActions in each state its Variants file names.",
	sample = FocusNavActionsSampleModule,
	variants = FocusNavActionsVariantsModule
})

return {
	name = FocusNavActions.name,
	summary = FocusNavActions.summary,
	roact = TypedReactModule,
	controls = FocusNavActions.controls,
	story = function(p1)
		-- upvalues: FocusNavActions (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = FocusNavActions.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}