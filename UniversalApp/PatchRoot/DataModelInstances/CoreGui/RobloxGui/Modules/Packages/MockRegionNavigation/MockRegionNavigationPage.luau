local MockRegionNavigation = script:FindFirstAncestor("MockRegionNavigation")
local Parent = MockRegionNavigation.Parent

return require(Parent.PageRuntime.routePage)(require(MockRegionNavigation.Generated.MockRegionNavigationDefinition), {
	viewModel = require(MockRegionNavigation.MockRegionNavigationViewModel),
	view = {
		react = function()
			-- upvalues: MockRegionNavigation (copy)
			return require(MockRegionNavigation.View.React.MockRegionNavigationView)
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