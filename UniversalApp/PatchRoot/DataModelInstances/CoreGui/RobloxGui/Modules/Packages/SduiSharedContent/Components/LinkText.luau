local Components = script:FindFirstAncestor("Components")
local LinkText = Components.LinkText

return require(Components.Parent.Parent.PageRuntime.defineView)({
	view = {
		react = function()
			-- upvalues: LinkText (copy)
			return require(LinkText.View.React.LinkTextView)
		end
	}
})