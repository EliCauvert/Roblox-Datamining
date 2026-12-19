local _ = script:FindFirstAncestor("SearchAutocomplete").Parent
local SearchAutocompleteSduiFeaturesModule = require(script.Parent.Generated.SearchAutocompleteSduiFeatures)

return function(Prefix, p1, SearchQuery): boolean
	-- upvalues: SearchAutocompleteSduiFeaturesModule (copy)
	local InputDataResult = SearchAutocompleteSduiFeaturesModule.SearchAutocomplete.inputData({ prefix = Prefix })
	local Suggestions = if InputDataResult == nil or InputDataResult.prefix ~= Prefix then nil else InputDataResult.suggestions
	local Suggestion = if type(Suggestions) == "table" then Suggestions[p1] else nil
	
	return type(Suggestion) == "table" and Suggestion.search_query == SearchQuery
end