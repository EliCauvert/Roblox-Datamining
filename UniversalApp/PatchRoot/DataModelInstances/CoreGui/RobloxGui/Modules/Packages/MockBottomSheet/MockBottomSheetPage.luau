local MockBottomSheet = script:FindFirstAncestor("MockBottomSheet")
local Parent = MockBottomSheet.Parent

return require(Parent.PageRuntime.routePage)(require(MockBottomSheet.Generated.MockBottomSheetDefinition), {
	viewModel = require(MockBottomSheet.MockBottomSheetViewModel),
	view = {
		react = function()
			-- upvalues: MockBottomSheet (copy)
			return require(MockBottomSheet.View.React.MockBottomSheetView)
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