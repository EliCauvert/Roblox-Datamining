local MockGlobalPage = script:FindFirstAncestor("MockGlobalPage")
local Parent = MockGlobalPage.Parent

return require(Parent.PageRuntime.routePage)(require(MockGlobalPage.Generated.MockGlobalPageDefinition), {
	viewModel = require(MockGlobalPage.MockGlobalPageViewModel),
	view = {
		react = function()
			-- upvalues: MockGlobalPage (copy)
			return require(MockGlobalPage.View.React.MockGlobalPageView)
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