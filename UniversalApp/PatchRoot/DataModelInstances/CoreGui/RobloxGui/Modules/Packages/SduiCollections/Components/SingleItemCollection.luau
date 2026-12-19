local Components = script:FindFirstAncestor("Components")
local SingleItemCollection = Components.SingleItemCollection

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "SingleItemCollection" }, {
	viewModel = require(SingleItemCollection.SingleItemCollectionViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: SingleItemCollection (copy)
			return require(SingleItemCollection.View.React.SingleItemCollectionView)
		end
	}
})