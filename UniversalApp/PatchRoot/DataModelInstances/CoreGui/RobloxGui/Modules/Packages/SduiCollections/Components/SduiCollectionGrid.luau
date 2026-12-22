local Components = script:FindFirstAncestor("Components")
local SduiCollectionGrid = Components.SduiCollectionGrid

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "SduiCollectionGrid" }, {
	viewModel = require(SduiCollectionGrid.ViewModel.SduiCollectionGridViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: SduiCollectionGrid (copy)
			return require(SduiCollectionGrid.View.React.SduiCollectionGridView)
		end
	}
})