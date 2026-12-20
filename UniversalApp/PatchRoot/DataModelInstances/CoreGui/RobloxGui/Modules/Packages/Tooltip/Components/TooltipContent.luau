local Components = script:FindFirstAncestor("Components")
local TooltipContent = Components.TooltipContent

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "TooltipContent" }, {
	viewModel = require(TooltipContent.TooltipContentViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: TooltipContent (copy)
			return require(TooltipContent.View.React.TooltipContentView)
		end
	}
})