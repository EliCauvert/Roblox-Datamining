local Components = script:FindFirstAncestor("Components")
local RevealRowsButtonWithDivider = Components.RevealRowsButtonWithDivider

return require(Components.Parent.Parent.PageRuntime.defineView)({
	view = {
		react = function()
			-- upvalues: RevealRowsButtonWithDivider (copy)
			return require(RevealRowsButtonWithDivider.View.React.RevealRowsButtonWithDividerView)
		end
	}
})