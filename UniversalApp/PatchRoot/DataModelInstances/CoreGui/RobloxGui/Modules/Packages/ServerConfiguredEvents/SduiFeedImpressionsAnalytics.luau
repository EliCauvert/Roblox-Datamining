local Parent = script:FindFirstAncestor("ServerConfiguredEvents").Parent
local SduiFeedImpressionsTelemetryModule = require(script.Parent.Generated.SduiFeedImpressionsTelemetry)
local SendSduiFeedImpressionsFunction = SduiFeedImpressionsTelemetryModule.sendSduiFeedImpressions
local SduiFeedImpressionsValidators = SduiFeedImpressionsTelemetryModule.sduiFeedImpressionsValidators

return {
	sendSduiFeedImpressions = function(List, List1, List2, PageContext)
		-- upvalues: Parent (copy), SduiFeedImpressionsValidators (copy), SendSduiFeedImpressionsFunction (copy)
		local DiscoveryEventErrorAnalyticsModule = require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics)
		
		if #List == 0 then return end
		if #List ~= #List1 or #List ~= #List2 then
			DiscoveryEventErrorAnalyticsModule.reportError("SendSduiFeedImpressionsArrayLengthMismatch", `feedItemPositions ({#List}), feedCollectionIds ({#List1}), and feedComponentTypes ({#List2}) must have equal length`, {
				feedItemPositionsCount = #List,
				feedCollectionIdsCount = #List1,
				feedComponentTypesCount = #List2
			})
			
			return
		end
		local config = {
			pageContext = PageContext,
			feedItemPositions = table.concat(List, ","),
			feedCollectionIds = table.concat(List1, ","),
			feedComponentTypes = table.concat(List2, ",")
		}
		local DefaultResult, DefaultResult2 = SduiFeedImpressionsValidators.Default(config)
		
		if DefaultResult then
			SendSduiFeedImpressionsFunction(PageContext, config)
			
			return
		else
			DiscoveryEventErrorAnalyticsModule.reportError("SduiFeedImpressionsEventInvalidInterface", DefaultResult2)
		end
	end
}