local MockSortDetailList = script:FindFirstAncestor("MockSortDetailList")
local Parent = MockSortDetailList.Parent

return require(Parent.SduiPage.routeSduiPage)(require(MockSortDetailList.Generated.MockSortDetailListDefinition), {
	viewModel = require(MockSortDetailList.MockSortDetailListViewModel),
	extensions = require(MockSortDetailList.MockSortDetailListPageExtensions),
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.SduiPage.View.React.sduiPageRuntimeReact)
		end
	},
	fixtures = function()
		-- upvalues: MockSortDetailList (copy)
		return require(MockSortDetailList.Data.Generated.MockSortDetailListFixtures)
	end
})