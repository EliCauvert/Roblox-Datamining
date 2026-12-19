local MockBundledSduiPage = script:FindFirstAncestor("MockBundledSduiPage")
local Parent = MockBundledSduiPage.Parent

return require(Parent.SduiPage.routeSduiPage)(require(MockBundledSduiPage.Generated.MockBundledSduiPageDefinition), {
	viewModel = require(MockBundledSduiPage.MockBundledSduiPageViewModel),
	extensions = {},
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.SduiPage.View.React.sduiPageRuntimeReact)
		end
	},
	fixtures = function()
		-- upvalues: MockBundledSduiPage (copy)
		return require(MockBundledSduiPage.Data.Generated.MockBundledSduiPageFixtures)
	end
})