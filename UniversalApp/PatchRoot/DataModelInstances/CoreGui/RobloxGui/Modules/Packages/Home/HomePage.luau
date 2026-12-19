local Home = script:FindFirstAncestor("Home")
local Parent = Home.Parent

return require(Parent.PageRuntime.routePage)(require(Home.Generated.HomeDefinition), {
	viewModel = require(Parent.PageRuntime.emptyViewModel),
	view = {
		react = function()
			-- upvalues: Parent (copy)
			return require(Parent.PageRuntime.View.React.blankView)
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