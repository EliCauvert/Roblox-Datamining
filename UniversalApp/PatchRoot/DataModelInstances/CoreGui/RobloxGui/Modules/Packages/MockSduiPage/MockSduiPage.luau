local MockSduiPage = script:FindFirstAncestor("MockSduiPage")
local Parent = MockSduiPage.Parent

return require(Parent.SduiPage.routeSduiPage)(require(MockSduiPage.Generated.MockSduiPageDefinition), {
	viewModel = require(MockSduiPage.MockSduiPageViewModel),
	extensions = require(MockSduiPage.MockSduiPagePageExtensions),
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.SduiPage.View.React.sduiPageRuntimeReact)
		end
	},
	fixtures = function()
		-- upvalues: MockSduiPage (copy)
		return require(MockSduiPage.Data.Generated.MockSduiPageFixtures)
	end
})