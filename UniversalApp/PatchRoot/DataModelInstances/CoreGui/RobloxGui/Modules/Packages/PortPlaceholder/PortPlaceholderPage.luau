local PortPlaceholder = script:FindFirstAncestor("PortPlaceholder")
local Parent = PortPlaceholder.Parent

return require(Parent.PageRuntime.routePage)(require(PortPlaceholder.Generated.PortPlaceholderDefinition), {
	viewModel = require(PortPlaceholder.PortPlaceholderViewModel),
	view = {
		react = function()
			-- upvalues: PortPlaceholder (copy)
			return require(PortPlaceholder.View.React.PortPlaceholderView)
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