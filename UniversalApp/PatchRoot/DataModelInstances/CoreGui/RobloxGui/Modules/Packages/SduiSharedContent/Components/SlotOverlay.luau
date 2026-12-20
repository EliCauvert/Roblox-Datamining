local Components = script:FindFirstAncestor("Components")
local SlotOverlay = Components.SlotOverlay

return require(Components.Parent.Parent.PageRuntime.defineView)({
	view = {
		react = function()
			-- upvalues: SlotOverlay (copy)
			return require(SlotOverlay.View.React.SlotOverlayView)
		end
	}
})