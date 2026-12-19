local Components = script:FindFirstAncestor("Components")
local TextIconRow = Components.TextIconRow

return require(Components.Parent.Parent.PageRuntime.defineView)({
	view = {
		react = function()
			-- upvalues: TextIconRow (copy)
			return require(TextIconRow.View.React.TextIconRowView)
		end
	}
})