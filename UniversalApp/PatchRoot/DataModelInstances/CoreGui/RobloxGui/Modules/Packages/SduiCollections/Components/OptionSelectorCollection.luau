local Components = script:FindFirstAncestor("Components")
local OptionSelectorCollection = Components.OptionSelectorCollection

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "OptionSelectorCollection" }, {
	viewModel = require(OptionSelectorCollection.ViewModel.OptionSelectorCollectionViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: OptionSelectorCollection (copy)
			return require(OptionSelectorCollection.View.React.OptionSelectorCollectionView)
		end
	}
})