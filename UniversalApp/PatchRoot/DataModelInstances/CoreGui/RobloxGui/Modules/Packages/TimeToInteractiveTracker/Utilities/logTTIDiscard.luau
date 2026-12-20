local TimeToInteractiveTracker = script:FindFirstAncestor("TimeToInteractiveTracker")
local TimeToInteractiveTrackerAnalyticsModule = require(TimeToInteractiveTracker.TimeToInteractiveTrackerAnalytics)
local NavigationEventPrefixModule = require(TimeToInteractiveTracker.Utilities.navigationEventPrefix)

return function(Text: string, Reason)
	-- upvalues: NavigationEventPrefixModule (copy), TimeToInteractiveTrackerAnalyticsModule (copy)
	if string.sub(Text, 1, #NavigationEventPrefixModule) == NavigationEventPrefixModule then
		TimeToInteractiveTrackerAnalyticsModule.sendLuaAppNavTTIDiscarded({ metricName = Text, reason = Reason })
		
		return
	end
end