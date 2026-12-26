-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 1.5ms ]]

local DiscoveryEventErrorLogger = require(script:FindFirstAncestor("SearchResults").Parent.DiscoveryUtils).DiscoveryEventErrorLogger

return function(p1)
	-- upvalues: DiscoveryEventErrorLogger (copy)
	if p1 == nil then
		return nil
	end
	if typeof(p1.prefix) ~= "string" or p1.suggestions == nil then
		DiscoveryEventErrorLogger.reportError("SearchAutocomplete", "toLegacyAutocompleteSuggestion: ranked data has no prefix or suggestions")
		
		return nil
	end
	local Entries = {}
	local SuggestionType = nil
	
	for _, Suggestion in p1.suggestions do
		local SearchQuery = Suggestion.search_query
		
		if typeof(SearchQuery) ~= "string" or SearchQuery == "" then
			DiscoveryEventErrorLogger.reportError("SearchAutocomplete", "toLegacyAutocompleteSuggestion: row has no search_query")
			
			return nil
		end
		SuggestionType = Suggestion.suggestion_type
		
		if SuggestionType == "SUGGESTION_TYPE_RICH" then
			table.insert(Entries, {
				type = 0,
				searchQuery = SearchQuery,
				canonicalTitle = if Suggestion.canonical_title and Suggestion.canonical_title ~= "" then Suggestion.canonical_title else SearchQuery,
				universeId = Suggestion.universe_id,
				position = Suggestion.position
			})
		elseif SuggestionType ~= "SUGGESTION_TYPE_QUERY" and SuggestionType ~= "SUGGESTION_TYPE_TRENDING_QUERY" then
			DiscoveryEventErrorLogger.reportError("SearchAutocomplete", "toLegacyAutocompleteSuggestion: unsupported suggestion_type", { suggestionType = tostring(SuggestionType) })
			
			return nil
		else
			table.insert(Entries, {
				type = 1,
				searchQuery = SearchQuery,
				position = Suggestion.position
			})
			continue
		end
	end
	return {
		prefix = p1.prefix,
		algorithmName = p1.algorithm_name or "",
		entries = Entries
	}
end