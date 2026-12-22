local MockRootDetail = script:FindFirstAncestor("MockRootDetail")
local Parent = MockRootDetail.Parent

return require(Parent.PageRuntime.routePage)(require(MockRootDetail.Generated.MockRootDetailDefinition), {
	viewModel = require(MockRootDetail.MockRootDetailViewModel),
	view = {
		react = function()
			-- upvalues: MockRootDetail (copy)
			return require(MockRootDetail.View.React.MockRootDetailView)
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