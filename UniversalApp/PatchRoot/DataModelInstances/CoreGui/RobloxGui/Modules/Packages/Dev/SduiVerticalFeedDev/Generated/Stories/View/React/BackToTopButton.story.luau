local SduiVerticalFeedDev = script:FindFirstAncestor("SduiVerticalFeedDev")
local Parent = SduiVerticalFeedDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local ComponentStoryModule = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)
local BackToTopButtonModule = require(Parent.SduiVerticalFeed.Components.BackToTopButton)
local BackToTopButtonSampleModule = require(SduiVerticalFeedDev.BackToTopButtonSample)
local BackToTopButtonVariantsModule = require(SduiVerticalFeedDev.Stories.BackToTopButtonVariants)
local ReactResult = BackToTopButtonModule.react()
local BackToTopButton = ComponentStoryModule({
	name = "BackToTopButton",
	summary = "BackToTopButton in each state its Variants file names.",
	sample = BackToTopButtonSampleModule,
	variants = BackToTopButtonVariantsModule
})

return {
	name = BackToTopButton.name,
	summary = BackToTopButton.summary,
	roact = TypedReactModule,
	controls = BackToTopButton.controls,
	story = function(p1)
		-- upvalues: BackToTopButton (copy), TypedReactModule (copy), ReactResult (copy)
		return TypedReactModule.createElement(ReactResult, {
			viewModel = BackToTopButton.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}