local Components = script:FindFirstAncestor("Components")
local SearchAutocompleteSuggestion = Components.SearchAutocompleteSuggestion

return require(Components.Parent.Parent.PageRuntime.defineView)({
	view = {
		react = function()
			-- upvalues: SearchAutocompleteSuggestion (copy)
			return require(SearchAutocompleteSuggestion.View.React.SearchAutocompleteSuggestionView)
		end
	}
})