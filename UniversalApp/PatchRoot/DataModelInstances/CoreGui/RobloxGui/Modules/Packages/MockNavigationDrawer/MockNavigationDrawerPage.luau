local MockNavigationDrawer = script:FindFirstAncestor("MockNavigationDrawer")
local Parent = MockNavigationDrawer.Parent

return require(Parent.PageRuntime.routePage)(require(MockNavigationDrawer.Generated.MockNavigationDrawerDefinition), {
	viewModel = require(MockNavigationDrawer.MockNavigationDrawerViewModel),
	view = {
		react = function()
			-- upvalues: MockNavigationDrawer (copy)
			return require(MockNavigationDrawer.View.React.MockNavigationDrawerView)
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