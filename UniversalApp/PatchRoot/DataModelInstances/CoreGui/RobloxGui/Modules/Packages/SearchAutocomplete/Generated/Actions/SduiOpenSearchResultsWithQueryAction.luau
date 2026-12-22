local SearchAutocomplete = script:FindFirstAncestor("SearchAutocomplete")
local _ = SearchAutocomplete.Parent
local OpenSearchResultsWithQueryModule = require(SearchAutocomplete.Actions.openSearchResultsWithQuery)
local OpenSearchResultsWithQueryTelemetryHandlerModule = require(SearchAutocomplete.Telemetry.openSearchResultsWithQueryTelemetryHandler)
local Tbl = {}
table.freeze(Tbl)

return {
	skipDefaultActionReport = true,
	handler = function(p1, p2, p3, p4)
		-- upvalues: Tbl (copy), OpenSearchResultsWithQueryModule (copy)
		return OpenSearchResultsWithQueryModule.handle(p1 and p1.actionParams or Tbl, p2, p3, p4, p1)
	end,
	telemetryHandler = OpenSearchResultsWithQueryTelemetryHandlerModule
}