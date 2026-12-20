local FlyoutSidePanelDev = script:FindFirstAncestor("FlyoutSidePanelDev")
local Parent = FlyoutSidePanelDev.Parent.Parent
local TypedReactModule = require(Parent.TypedReact.TypedReact)
local FlyoutSidePanelViewModule = require(Parent.FlyoutSidePanel.View.React.FlyoutSidePanelView)
local v1 = require(Parent.Dev.PageRuntimeDev.Stories.componentStory)({
	name = "FlyoutSidePanel",
	summary = "FlyoutSidePanel in each state its Variants file names.",
	sample = require(FlyoutSidePanelDev.FlyoutSidePanelSample),
	variants = require(FlyoutSidePanelDev.Stories.FlyoutSidePanelVariants)
})

return {
	name = v1.name,
	summary = v1.summary,
	roact = TypedReactModule,
	controls = v1.controls,
	story = function(p1)
		-- upvalues: v1 (copy), TypedReactModule (copy), FlyoutSidePanelViewModule (copy)
		return TypedReactModule.createElement(FlyoutSidePanelViewModule, {
			viewModel = v1.apply(if p1 then p1.controls else nil).viewModel
		})
	end
}