local SduiLoggerTelemetryModule = require(script.Parent.Generated.SduiLoggerTelemetry)
local SendDiscoverySduiErrorDetailsFunction = SduiLoggerTelemetryModule.sendDiscoverySdui_ErrorDetails
local SendDiscoverySduiFeedStatsFunction = SduiLoggerTelemetryModule.sendDiscoverySdui_FeedStats

return table.freeze({
	sendErrorCounter = SduiLoggerTelemetryModule.sendDiscoverySdui_ErrorCounter,
	logErrorDetails = function(p1, p2)
		-- upvalues: SendDiscoverySduiErrorDetailsFunction (copy)
		SendDiscoverySduiErrorDetailsFunction(p2, p1)
	end,
	sendCounter = SduiLoggerTelemetryModule.sendDiscoverySdui_Counter,
	logFeedStats = function(p1, p2)
		-- upvalues: SendDiscoverySduiFeedStatsFunction (copy)
		SendDiscoverySduiFeedStatsFunction(p2, p1)
	end
})