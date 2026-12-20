local ShowMoreClickTelemetryModule = require(script.Parent.Parent.Generated.ShowMoreClickTelemetry)
local SendShowMoreClickFunction = ShowMoreClickTelemetryModule.sendShowMoreClick
local ShowMoreClickValidators = ShowMoreClickTelemetryModule.showMoreClickValidators

return table.freeze({
	showMoreClickEvent = function(p1, p2)
		-- upvalues: ShowMoreClickValidators (copy), SendShowMoreClickFunction (copy)
		local DiscoveryEventErrorAnalyticsModule = require(script.Parent.Parent.Telemetry.DiscoveryEventErrorAnalytics)
		local DefaultResult, DefaultResult2 = ShowMoreClickValidators.Default(p2)
		
		if not DefaultResult then
			DiscoveryEventErrorAnalyticsModule.reportError("ShowMoreClickEventInvalidInterface", DefaultResult2)
		end
		SendShowMoreClickFunction(p1, p2)
	end
})