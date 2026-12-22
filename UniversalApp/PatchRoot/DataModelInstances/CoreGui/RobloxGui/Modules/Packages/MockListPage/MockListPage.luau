local MockListPage = script:FindFirstAncestor("MockListPage")
local Parent = MockListPage.Parent

return require(Parent.PageRuntime.routePage)(require(MockListPage.Generated.MockListPageDefinition), {
	viewModel = require(MockListPage.ViewModel.MockListPageViewModel),
	view = {
		react = function()
			-- upvalues: MockListPage (copy)
			return require(MockListPage.View.React.MockListPageView)
		end
	},
	rows = {
		react = {
			carousel = function()
				-- upvalues: MockListPage (copy)
				return require(MockListPage.View.React.CarouselRow)
			end,
			text = function()
				-- upvalues: MockListPage (copy)
				return require(MockListPage.View.React.TextRow)
			end,
			collectionGrid = function()
				-- upvalues: MockListPage (copy)
				return require(MockListPage.View.React.CollectionGridRow)
			end
		}
	},
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.PageRuntime.View.React.pageRuntimeReact)
		end
	},
	extensions = {}
})