local Parent = script:FindFirstAncestor("SduiVerticalFeed").Parent
local FindAnalyticsFieldModule = require(Parent.SduiBuilder.findAnalyticsField)
local IsPlaceholderConfigFunction = require(Parent.SduiBuilder.SduiPlaceholderConfig).isPlaceholderConfig
local SduiErrorType = require(Parent.SduiBuilder.SduiErrors).SduiErrorType

return function(List, p1, p2)
	-- upvalues: Parent (copy), SduiErrorType (copy), IsPlaceholderConfigFunction (copy), FindAnalyticsFieldModule (copy)
	local SduiFeedImpressionsAnalyticsModule = require(Parent.ServerConfiguredEvents.SduiFeedImpressionsAnalytics)
	
	if not List or #List == 0 then return end
	local List1 = {}
	local List2 = {}
	local List3 = {}
	
	for _, value in List do
		if value > 0 then
			local v1 = if p1 then p1[value] else nil
			
			if v1 == nil then
				p2.dependencies.logger.reportError(SduiErrorType.FailedToLogFeedImpressions, {
					name = "SduiFeedImpressionsDetector",
					message = `feed item index {value} detected with no matching componentConfig`
				}, p2.appPage)
			elseif not IsPlaceholderConfigFunction(v1) then
				local ComponentType = FindAnalyticsFieldModule("componentType", v1.analyticsData) or (v1.componentType or "unknown")
				local CollectionId = FindAnalyticsFieldModule("collectionId", v1.analyticsData)
				local Text: string = if CollectionId == nil then "" else tostring(CollectionId)
				table.insert(List1, value)
				table.insert(List2, Text)
				table.insert(List3, (tostring(ComponentType)))
			end
		end
	end
	if #List1 > 0 then
		SduiFeedImpressionsAnalyticsModule.sendSduiFeedImpressions(List1, List2, List3, p2.appPage)
	end
end