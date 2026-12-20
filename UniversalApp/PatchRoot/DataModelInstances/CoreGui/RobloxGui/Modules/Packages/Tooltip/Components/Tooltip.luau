local Components = script:FindFirstAncestor("Components")
local Tooltip = Components.Tooltip

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "Tooltip" }, {
	viewModel = require(Tooltip.TooltipViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: Tooltip (copy)
			return require(Tooltip.View.React.TooltipView)
		end
	}
})