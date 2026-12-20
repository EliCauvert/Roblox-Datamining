local EntryType = require(script.Parent.suggestionEventStrings).EntryType
local ReportErrorFunction = require(script:FindFirstAncestor("SearchAutocomplete").Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics).reportError

local function _(p1)
	return if type(p1) == "string" then p1 else nil
end

local _ = function(p1)
	return if type(p1) == "number" then p1 else nil
end

local function toEntry(p1)
	-- upvalues: ReportErrorFunction (copy), EntryType (copy)
	local v1 = if type(p1) == "table" then p1 else nil
	local SearchQuery1 = nil
	
	if v1 then
		local SearchQuery = v1.search_query
		SearchQuery1 = if type(SearchQuery) == "string" then SearchQuery else nil
	else
		SearchQuery1 = nil
	end
	if v1 == nil or SearchQuery1 == nil or SearchQuery1 == "" then
		ReportErrorFunction("SearchAutocomplete", "toLegacyAutocompleteSuggestion: row has no search_query")
		
		return nil
	end
	local SuggestionType = v1.suggestion_type
	
	if SuggestionType == "SUGGESTION_TYPE_RICH" then
		local CanonicalTitle = v1.canonical_title
		local CanonicalTitle1 = if type(CanonicalTitle) == "string" then CanonicalTitle else nil
		local UniverseId = v1.universe_id
		local Position = v1.position
		
		return {
			type = EntryType.Rich,
			searchQuery = SearchQuery1,
			canonicalTitle = if CanonicalTitle1 == nil or CanonicalTitle1 == "" then SearchQuery1 else CanonicalTitle1,
			universeId = if type(UniverseId) == "string" then UniverseId else nil,
			position = if type(Position) == "number" then Position else nil
		}
	elseif SuggestionType == "SUGGESTION_TYPE_QUERY" or SuggestionType == "SUGGESTION_TYPE_TRENDING_QUERY" then
		local Position = v1.position
		
		return {
			type = EntryType.Keyword,
			searchQuery = SearchQuery1,
			position = if type(Position) == "number" then Position else nil
		}
	else
		ReportErrorFunction("SearchAutocomplete", "toLegacyAutocompleteSuggestion: unsupported suggestion_type", { suggestionType = tostring(SuggestionType) })
		
		return nil
	end
end

return function(p1)
	-- upvalues: ReportErrorFunction (copy), toEntry (copy)
	if p1 == nil then
		return nil
	end
	local Prefix = p1.prefix
	local Prefix1 = if type(Prefix) == "string" then Prefix else nil
	local Suggestions = p1.suggestions
	
	if Prefix1 == nil or type(Suggestions) ~= "table" then
		ReportErrorFunction("SearchAutocomplete", "toLegacyAutocompleteSuggestion: ranked data has no prefix or suggestions")
		
		return nil
	end
	local Entries = {}
	
	for _, suggestion in Suggestions do
		local Entry = toEntry(suggestion)
		
		if Entry == nil then
			return nil
		end
		table.insert(Entries, Entry)
	end
	local AlgorithmName = p1.algorithm_name
	
	return {
		prefix = Prefix1,
		algorithmName = (if type(AlgorithmName) == "string" then AlgorithmName else nil) or "",
		entries = Entries
	}
end