local Components = script:FindFirstAncestor("Components")
local InfoIcon = Components.InfoIcon

return require(Components.Parent.Parent.PageRuntime.defineView)({
	view = {
		react = function()
			-- upvalues: InfoIcon (copy)
			return require(InfoIcon.View.React.InfoIconView)
		end
	}
})