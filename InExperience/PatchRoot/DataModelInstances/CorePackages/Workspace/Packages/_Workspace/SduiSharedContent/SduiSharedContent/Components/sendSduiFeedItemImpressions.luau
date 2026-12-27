local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local SduiCoreSystemModule = require(Parent.SduiCoreSystem)
local FindAnalyticsFieldFunction = SduiCoreSystemModule.findAnalyticsField
local SduiBuilder = SduiCoreSystemModule.SduiBuilder
local SduiErrorType = SduiCoreSystemModule.SduiErrors.SduiErrorType
local SendSduiFeedImpressionsFunction = require(Parent.UnifiedLogging).sendSduiFeedImpressions

return function(p1, p2, List, p3)
	-- upvalues: SduiErrorType (copy), FindAnalyticsFieldFunction (copy), SduiBuilder (copy), SendSduiFeedImpressionsFunction (copy)
	local List1 = {}
	local List2 = {}
	local List3 = {}
	
	for _, value in List do
		if value > 0 then
			local v1 = p2 and p2[value]
			
			if v1 == nil then
				p1.dependencies.logger.reportError(SduiErrorType.FailedToLogFeedImpressions, {
					name = "sendSduiFeedItemImpressions",
					message = `feed item index {value} detected with no matching componentConfig`
				}, p1.appPage)
			else
				local ComponentType = FindAnalyticsFieldFunction("componentType", v1.analyticsData) or (SduiBuilder.getComponentType(v1, p1) or "unknown")
				local CollectionId = FindAnalyticsFieldFunction("collectionId", v1.analyticsData)
				local Text: string = if CollectionId == nil then "" else tostring(CollectionId)
				table.insert(List1, value)
				table.insert(List2, Text)
				table.insert(List3, (tostring(ComponentType)))
			end
		end
	end
	if #List1 > 0 then
		SendSduiFeedImpressionsFunction(List1, List2, List3, p3)
	end
end