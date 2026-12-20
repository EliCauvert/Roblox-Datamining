local _ = script:FindFirstAncestor("FlyoutSidePanelDev").Parent.Parent.FlyoutSidePanel

return function()
	return {
		isDebugShown = function(_): boolean
			return true
		end,
		onDebugActivated = function() end
	}
end