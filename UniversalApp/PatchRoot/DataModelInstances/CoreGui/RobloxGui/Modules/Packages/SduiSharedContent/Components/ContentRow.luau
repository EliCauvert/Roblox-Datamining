local Components = script:FindFirstAncestor("Components")
local ContentRow = Components.ContentRow

return require(Components.Parent.Parent.PageRuntime.defineView)({
	view = {
		react = function()
			-- upvalues: ContentRow (copy)
			return require(ContentRow.View.React.ContentRowView)
		end
	}
})