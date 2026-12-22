local Components = script:FindFirstAncestor("Components")
local SearchIconButton = Components.SearchIconButton

return require(Components.Parent.Parent.PageRuntime.defineView)({
	view = {
		react = function()
			-- upvalues: SearchIconButton (copy)
			return require(SearchIconButton.View.React.SearchIconButtonView)
		end
	}
})