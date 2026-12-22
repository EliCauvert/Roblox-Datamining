local Components = script:FindFirstAncestor("Components")
local SearchAutocomplete = Components.SearchAutocomplete

return require(Components.Parent.Parent.PageRuntime.defineComponent)({ name = "SearchAutocomplete" }, {
	viewModel = require(SearchAutocomplete.SearchAutocompleteViewModel),
	extensions = {},
	view = {
		react = function()
			-- upvalues: SearchAutocomplete (copy)
			return require(SearchAutocomplete.View.React.SearchAutocompleteView)
		end
	}
})