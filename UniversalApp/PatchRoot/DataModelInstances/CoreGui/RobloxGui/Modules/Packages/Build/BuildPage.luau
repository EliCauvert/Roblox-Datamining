local Build = script:FindFirstAncestor("Build")
local Parent = Build.Parent

return require(Parent.PageRuntime.routePage)(require(Build.Generated.BuildDefinition), {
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