local SearchResults = script:FindFirstAncestor("SearchResults")
local SduiErrorType = require(SearchResults.Parent.SduiBuilder.SduiErrors).SduiErrorType
local SearchResultsTelemetryModule = require(SearchResults.Generated.SearchResultsTelemetry)

local function _(List): boolean
	for _ in List do
		return true
	end
	return false
end

return {
	handle = function(p1, List, List1, p2, _, _)
		-- upvalues: SduiErrorType (copy), SearchResultsTelemetryModule (copy)
		if p2 == nil then
			p1.dependencies.logger.reportError(SduiErrorType.FailedToLogQueryImpressions, {
				name = "SduiQueryImpressionsHandler",
				message = "Missing collectionAnalyticsData"
			}, p1.appPage)
			
			return
		end
		if next(List) ~= nil then
			local Flag = false
			
			for _ in List1 do
				Flag = true
				break
			end
			if Flag then
				local List2 = {}
				local List3 = {}
				
				for _, value in List do
					local Entry = List1[value]
					
					if Entry then
						table.insert(List2, (tostring(value)))
						local QueryText = Entry.queryText
						table.insert(List3, if type(QueryText) == "string" then QueryText else "")
					else
						p1.dependencies.logger.reportError(SduiErrorType.FailedToLogQueryImpressions, {
							name = "SduiQueryImpressionsHandler",
							message = `Missing itemData at index {value}`
						}, p1.appPage)
					end
				end
				if #List3 ~= 0 then
					SearchResultsTelemetryModule.sendQueryImpressions(p1.appPage, {
						absPositions = table.concat(List2, ","),
						queryTexts = table.concat(List3, ","),
						sortPos = p2.collectionPosition,
						sortId = tostring(p2.collectionId),
						componentType = p2.collectionComponentType or "Pill"
					})
					
					return
				end
				return
			end
		end
	end
}