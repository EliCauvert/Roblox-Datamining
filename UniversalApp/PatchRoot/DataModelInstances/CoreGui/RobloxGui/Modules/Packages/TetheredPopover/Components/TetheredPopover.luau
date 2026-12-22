local Components = script:FindFirstAncestor("Components")
local TetheredPopover = Components.TetheredPopover

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "TetheredPopover" }, {
	viewModel = require(TetheredPopover.TetheredPopoverViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: TetheredPopover (copy)
			return require(TetheredPopover.View.React.TetheredPopoverView)
		end
	}
})