local Parent = script:FindFirstAncestor("GameTile").Parent
local NotInterestedTelemetryModule = require(script.Parent.Generated.NotInterestedTelemetry)
local SendNotInterestedFeedbackFormActionFunction = NotInterestedTelemetryModule.sendNotInterestedFeedbackFormAction
local NotInterestedFeedbackFormActionValidators = NotInterestedTelemetryModule.notInterestedFeedbackFormActionValidators

return table.freeze({
	Discovery_NotInterestedMissingAppPage = NotInterestedTelemetryModule.Discovery_NotInterestedMissingAppPage,
	Discovery_NotInterestedUserSignalFailed = NotInterestedTelemetryModule.Discovery_NotInterestedUserSignalFailed,
	logNotInterestedMissingAppPage = NotInterestedTelemetryModule.sendDiscovery_NotInterestedMissingAppPage,
	logNotInterestedUserSignalFailed = NotInterestedTelemetryModule.sendDiscovery_NotInterestedUserSignalFailed,
	sendNotInterestedFeedbackFormAction = function(p1, p2)
		-- upvalues: Parent (copy), NotInterestedFeedbackFormActionValidators (copy), SendNotInterestedFeedbackFormActionFunction (copy)
		local DiscoveryEventErrorAnalyticsModule = require(Parent.DiscoveryAnalytics.Telemetry.DiscoveryEventErrorAnalytics)
		
		if not p1 then
			DiscoveryEventErrorAnalyticsModule.reportError("NotInterestedFeedbackFormActionInvalidInterface", "event is missing context")
		end
		local DefaultResult, DefaultResult2 = NotInterestedFeedbackFormActionValidators.Default(p2)
		
		if not DefaultResult then
			DiscoveryEventErrorAnalyticsModule.reportError("NotInterestedFeedbackFormActionInvalidInterface", DefaultResult2)
		end
		SendNotInterestedFeedbackFormActionFunction(p1, p2)
	end
})