local Parent = script:FindFirstAncestor("DiscoverySdui").Parent
local SduiErrorsModule = require(Parent.SduiBuilder.SduiErrors)

return {
	handle = function(p1, List, List1, p2, _, _)
		-- upvalues: Parent (copy), SduiErrorsModule (copy)
		local FilterImpressionsAnalyticsModule = require(Parent.GameFilters.FilterImpressionsAnalytics)
		
		if not p2 then
			p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.FailedToLogFilterImpressions, {
				name = "SduiFilterImpressionsHandler",
				message = "Missing collectionAnalyticsData"
			}, p1.appPage)
			
			return
		end
		local Flag = false
		
		for _ in List1 do
			Flag = true
			break
		end
		if next(List) == nil or not Flag then return end
		local List2 = {}
		local List3 = {}
		local List4 = {}
		local List5 = {}
		
		for _, value in List do
			local Entry = List1[value]
			
			if Entry then
				table.insert(List2, (tostring(value)))
				table.insert(List3, Entry.filterId or Entry.id)
				table.insert(List4, Entry.selectedOptionId or "")
				table.insert(List5, Entry.selectedOptionContextTag or "0")
			else
				p1.dependencies.logger.reportError(SduiErrorsModule.SduiErrorType.FailedToLogFilterImpressions, {
					name = "SduiFilterImpressionsHandler",
					message = `Missing itemData at index {value}`
				}, p1.appPage)
			end
		end
		if #List3 ~= 0 then
			FilterImpressionsAnalyticsModule.logFilterImpressions(p1.appPage, {
				absPositions = table.concat(List2, ","),
				filterIds = table.concat(List3, ","),
				selectedOptionIds = table.concat(List4, ","),
				selectedOptionContextTags = table.concat(List5, ","),
				gameSetTypeId = tostring(p2.collectionId),
				gameSetTargetId = p2.gameSetTargetId,
				sortPos = p2.collectionPosition
			})
			
			return
		end
	end
}