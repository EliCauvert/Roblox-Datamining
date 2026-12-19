local MockPersistentPanel = script:FindFirstAncestor("MockPersistentPanel")
local Parent = MockPersistentPanel.Parent

return require(Parent.PageRuntime.routePage)(require(MockPersistentPanel.Generated.MockPersistentPanelDefinition), {
	viewModel = require(MockPersistentPanel.MockPersistentPanelViewModel),
	view = {
		react = function()
			-- upvalues: MockPersistentPanel (copy)
			return require(MockPersistentPanel.View.React.MockPersistentPanelView)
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