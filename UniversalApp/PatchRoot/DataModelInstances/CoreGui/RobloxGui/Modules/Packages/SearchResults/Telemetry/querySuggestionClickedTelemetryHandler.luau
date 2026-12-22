local SearchResults = script:FindFirstAncestor("SearchResults")
local SearchResultsTelemetryModule = require(SearchResults.Generated.SearchResultsTelemetry)
local GetActionTelemetryFieldValueModule = require(SearchResults.Parent.SduiBuilder.getActionTelemetryFieldValue)

return function(p1, p2, p3)
	-- upvalues: GetActionTelemetryFieldValueModule (copy), SearchResultsTelemetryModule (copy)
	local ActionParams = if p1 then p1.actionParams else nil
	local QueryText = GetActionTelemetryFieldValueModule(p1, p2, "queryText") or (if ActionParams then ActionParams.searchQuery else nil)
	
	if type(QueryText) == "string" and QueryText ~= "" then
		local ItemPosition = GetActionTelemetryFieldValueModule(p1, p2, "itemPosition")
		local CollectionPosition = GetActionTelemetryFieldValueModule(p1, p2, "collectionPosition")
		local CollectionId = GetActionTelemetryFieldValueModule(p1, p2, "collectionId")
		SearchResultsTelemetryModule.sendQuerySuggestionClicked(p3.appPage, {
			componentType = "Pill",
			pos = if type(ItemPosition) == "number" then ItemPosition else nil,
			sortPos = tonumber(CollectionPosition),
			sortId = if CollectionId == nil then nil else tostring(CollectionId),
			queryText = QueryText
		})
		
		return
	end
end