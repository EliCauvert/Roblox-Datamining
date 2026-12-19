local MockSubtabs = script:FindFirstAncestor("MockSubtabs")
local Parent = MockSubtabs.Parent

return require(Parent.PageRuntime.routePage)(require(MockSubtabs.Generated.MockSubtabsDefinition), {
	viewModel = require(MockSubtabs.MockSubtabsViewModel),
	view = {
		react = function()
			-- upvalues: MockSubtabs (copy)
			return require(MockSubtabs.View.React.MockSubtabsView)
		end
	},
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.PageRuntime.View.React.pageRuntimeReact)
		end
	},
	extensions = {}
}, {
	subtabRow = function()
		-- upvalues: Parent (copy)
		return require(Parent.ViewSwitcher.subtabRow)
	end
})