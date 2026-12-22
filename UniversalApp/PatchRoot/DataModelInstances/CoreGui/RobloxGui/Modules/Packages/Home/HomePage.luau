local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent

return require(Parent.SduiPage.routeSduiPage)(require(Home.Generated.HomeDefinition), {
	viewModel = require(Parent.PageRuntime.emptyViewModel),
	extensions = require(Home.HomePageExtensions),
	runtime = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.SduiPage.View.React.sduiPageRuntimeReact)
		end
	}
})