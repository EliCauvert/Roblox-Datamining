local MockSduiSheet = script:FindFirstAncestor("MockSduiSheet")
local Parent = MockSduiSheet.Parent

return require(Parent.SduiPage.routeSduiPage)(require(MockSduiSheet.Generated.MockSduiSheetDefinition), {
	viewModel = require(MockSduiSheet.MockSduiSheetViewModel),
	extensions = {},
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.SduiPage.View.React.sduiPageRuntimeReact)
		end
	}
})