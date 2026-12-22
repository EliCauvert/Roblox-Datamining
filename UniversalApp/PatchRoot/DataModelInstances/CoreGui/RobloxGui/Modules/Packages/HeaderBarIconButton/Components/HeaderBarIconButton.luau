local Components = script:FindFirstAncestor("Components")
local HeaderBarIconButton = Components.HeaderBarIconButton

return require(Components.Parent.Parent.PageRuntime.defineView)({
	view = {
		react = function()
			-- upvalues: HeaderBarIconButton (copy)
			return require(HeaderBarIconButton.View.React.HeaderBarIconButtonView)
		end
	}
})