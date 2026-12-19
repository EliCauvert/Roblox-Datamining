local Parent = script:FindFirstAncestor("SearchAutocompleteDev").Parent.Parent

local function _()
	-- upvalues: Parent (copy)
	return require(Parent.SearchAutocomplete.Components.SearchAutocompleteSuggestion.View.React.SearchAutocompleteSuggestionView)
end

local _ = function(_, p1)
	return p1
end

return function()
	-- upvalues: Parent (copy)
	local _ = require(Parent.SearchAutocomplete.Components.SearchAutocompleteSuggestion.View.React.SearchAutocompleteSuggestionView)
	
	return { title = "obby", isRich = false, layoutOrder = 2 }
end