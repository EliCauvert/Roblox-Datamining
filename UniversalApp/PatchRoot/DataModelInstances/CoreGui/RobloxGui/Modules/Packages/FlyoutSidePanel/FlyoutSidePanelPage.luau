local FlyoutSidePanel = script:FindFirstAncestor("FlyoutSidePanel")
local Parent = FlyoutSidePanel.Parent

return require(Parent.PageRuntime.routePage)(require(FlyoutSidePanel.Generated.FlyoutSidePanelDefinition), {
	viewModel = require(FlyoutSidePanel.FlyoutSidePanelViewModel),
	view = {
		react = function()
			-- upvalues: FlyoutSidePanel (copy)
			return require(FlyoutSidePanel.View.React.FlyoutSidePanelView)
		end
	},
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.PageRuntime.View.React.pageRuntimeReact)
		end
	},
	extensions = {}
})