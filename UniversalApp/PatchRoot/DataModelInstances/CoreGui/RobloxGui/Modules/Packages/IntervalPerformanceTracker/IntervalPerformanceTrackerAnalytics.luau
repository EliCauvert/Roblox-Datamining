local IntervalPerformanceTrackerTelemetryModule = require(script.Parent.Generated.IntervalPerformanceTrackerTelemetry)
local SendLuaIntervalPerformanceTrackerTelemetryFunction = IntervalPerformanceTrackerTelemetryModule.sendLuaIntervalPerformanceTrackerTelemetry
local SendRobloxFPSMetricsFunction = IntervalPerformanceTrackerTelemetryModule.sendRobloxFPSMetrics

return table.freeze({
	logIntervalEvent = function(p1)
		-- upvalues: SendLuaIntervalPerformanceTrackerTelemetryFunction (copy)
		SendLuaIntervalPerformanceTrackerTelemetryFunction(p1)
	end,
	sendIntervalFPSStat = IntervalPerformanceTrackerTelemetryModule.sendIntervalFPSStat,
	logFPSMetrics = function(p1, p2)
		-- upvalues: SendRobloxFPSMetricsFunction (copy)
		SendRobloxFPSMetricsFunction(p1, p2)
	end,
	sendFrameBucket = IntervalPerformanceTrackerTelemetryModule.sendLuaScrollFrameBucket,
	sendScrollSession = IntervalPerformanceTrackerTelemetryModule.sendLuaScrollSession
})