local Components = script:FindFirstAncestor("Components")
local AssociatedItemsRow = Components.AssociatedItemsRow

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "AssociatedItemsRow" }, {
	viewModel = require(AssociatedItemsRow.AssociatedItemsRowViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: AssociatedItemsRow (copy)
			return require(AssociatedItemsRow.View.React.AssociatedItemsRowView)
		end
	}
})