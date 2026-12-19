local MockCenterSheet = script:FindFirstAncestor("MockCenterSheet")
local Parent = MockCenterSheet.Parent

return require(Parent.PageRuntime.routePage)(require(MockCenterSheet.Generated.MockCenterSheetDefinition), {
	viewModel = require(MockCenterSheet.MockCenterSheetViewModel),
	view = {
		react = function()
			-- upvalues: MockCenterSheet (copy)
			return require(MockCenterSheet.View.React.MockCenterSheetView)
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