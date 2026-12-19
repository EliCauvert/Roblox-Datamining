local Components = script:FindFirstAncestor("Components")
local TileFooter = Components.TileFooter

return require(Components.Parent.Parent.PageRuntime.defineView)({
	view = {
		react = function()
			-- upvalues: TileFooter (copy)
			return require(TileFooter.View.React.TileFooterView)
		end
	}
})