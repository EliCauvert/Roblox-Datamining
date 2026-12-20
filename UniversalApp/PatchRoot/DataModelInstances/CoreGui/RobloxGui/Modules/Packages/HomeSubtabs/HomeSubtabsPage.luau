local HomeSubtabs = script:FindFirstAncestor("HomeSubtabs")
local Parent = HomeSubtabs.Parent

return require(Parent.PageRuntime.routePage)(require(HomeSubtabs.Generated.HomeSubtabsDefinition), {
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
}, {
	subtabRow = function()
		-- upvalues: Parent (copy)
		return require(Parent.ViewSwitcher.subtabRow)
	end
})