local _ = script:FindFirstAncestor("SearchAutocomplete").Parent
local config = {
	Games = true,
	Players = true,
	Auto = true,
	TopResults = true
}

return table.freeze({
	isOmniSearchType = function(p1): boolean
		-- upvalues: config (copy)
		return config[p1] ~= nil
	end,
	resolveSearchQuery = function(p1)
		local SearchQuery = if p1 then p1.searchQuery else nil
		
		return if type(SearchQuery) == "string" and SearchQuery ~= "" then SearchQuery else nil
	end,
	resolveSearchType = function(p1)
		-- upvalues: config (copy)
		local SearchType = if p1 then p1.searchType else nil
		
		return if SearchType == nil or SearchType == "" then "TopResults" elseif type(SearchType) == "string" and config[SearchType] ~= nil then SearchType else nil
	end,
	resolveIsAutocompleteSuggestion = function(p1): boolean
		return p1 ~= nil and p1.isAutocompleteSuggestion == true
	end
})