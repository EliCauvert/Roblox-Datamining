local SearchAutocomplete = script:FindFirstAncestor("SearchAutocomplete")
local _ = SearchAutocomplete.Parent
local SearchAutocompleteTelemetryModule = require(SearchAutocomplete.Generated.SearchAutocompleteTelemetry)
local OpenSearchResultsWithQueryParametersModule = require(SearchAutocomplete.openSearchResultsWithQueryParameters)

return function(p1, _, p2)
	-- upvalues: OpenSearchResultsWithQueryParametersModule (copy), SearchAutocompleteTelemetryModule (copy)
	local ActionParams = if p1 then p1.actionParams else nil
	local ResolveSearchQueryResult = OpenSearchResultsWithQueryParametersModule.resolveSearchQuery(ActionParams)
	local ResolveSearchTypeResult = OpenSearchResultsWithQueryParametersModule.resolveSearchType(ActionParams)
	
	if ResolveSearchQueryResult == nil or ResolveSearchTypeResult == nil then return end
	if not OpenSearchResultsWithQueryParametersModule.resolveIsAutocompleteSuggestion(ActionParams) then
		SearchAutocompleteTelemetryModule.sendOpenSearchResultsWithQueryDeeplink(p2.appPage, {
			kwd = ResolveSearchQueryResult,
			searchType = ResolveSearchTypeResult
		})
		
		return
	end
end