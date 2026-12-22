local Components = script:FindFirstAncestor("Components")
local SduiPlaceholder = Components.SduiPlaceholder

return require(Components.Parent.Parent.PageRuntime.defineView)({
	view = {
		react = function()
			-- upvalues: SduiPlaceholder (copy)
			return require(SduiPlaceholder.View.React.SduiPlaceholderView)
		end
	}
})