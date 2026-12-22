local MockTemplateApiPage = script:FindFirstAncestor("MockTemplateApiPage")
local Parent = MockTemplateApiPage.Parent

return require(Parent.SduiPage.routeSduiPage)(require(MockTemplateApiPage.Generated.MockTemplateApiPageDefinition), {
	viewModel = require(MockTemplateApiPage.MockTemplateApiPageViewModel),
	extensions = require(MockTemplateApiPage.MockTemplateApiPagePageExtensions),
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.SduiPage.View.React.sduiPageRuntimeReact)
		end
	},
	fixtures = function()
		-- upvalues: MockTemplateApiPage (copy)
		return require(MockTemplateApiPage.Data.Generated.MockTemplateApiPageFixtures)
	end
})