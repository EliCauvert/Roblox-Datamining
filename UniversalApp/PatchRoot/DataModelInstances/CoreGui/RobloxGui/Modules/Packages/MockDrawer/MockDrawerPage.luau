local MockDrawer = script:FindFirstAncestor("MockDrawer")
local Parent = MockDrawer.Parent

return require(Parent.PageRuntime.routePage)(require(MockDrawer.Generated.MockDrawerDefinition), {
	viewModel = require(MockDrawer.MockDrawerViewModel),
	view = {
		react = function()
			-- upvalues: MockDrawer (copy)
			return require(MockDrawer.View.React.MockDrawerView)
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