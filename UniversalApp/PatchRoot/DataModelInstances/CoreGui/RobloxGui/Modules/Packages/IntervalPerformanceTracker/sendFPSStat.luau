local Parent = script.Parent
local Parent1 = Parent.Parent
local GetUserAgentFunction = require(Parent1.HttpClient.codecs).getUserAgent
local GetPlatformValueModule = require(Parent1.TelemetryFields.getPlatformValue)
local IntervalPerformanceTrackerAnalyticsModule = require(Parent.IntervalPerformanceTrackerAnalytics)

local function getPayload(Payload, Duration, AverageFps)
	-- upvalues: GetUserAgentFunction (copy), GetPlatformValueModule (copy)
	local RunService = game:GetService("RunService")
	
	return {
		appVersion = RunService:GetRobloxVersion(),
		userAgent = GetUserAgentFunction(),
		coreScriptVersion = RunService:GetCoreScriptVersion(),
		platform = GetPlatformValueModule(),
		intervalName = Payload.intervalName,
		duration = Duration,
		averageFPS = Payload.averageFPS,
		averageFps = AverageFps,
		frameBuckets = Payload.frameBuckets,
		frameTimeAvgMs = Payload.frameTimeAvgMs,
		frameTimeDistributionMs = Payload.frameTimeDistributionMs,
		frameTimeStdDevMs = Payload.frameTimeStdDevMs,
		framesCount = Payload.framesCount,
		longestFrameTime = Payload.longestFrameTime,
		rawFrameTimesMs = Payload.rawFrameTimesMs,
		scroll_type = Payload.scroll_type
	}
end

return function(p1)
	-- upvalues: getPayload (copy), IntervalPerformanceTrackerAnalyticsModule (copy)
	local IsShouldExcludeEventStream = p1.shouldExcludeEventStream ~= false
	local Payload = getPayload(p1.metaData, p1.interval, p1.averageFps)
	
	if not p1.shouldExcludeStat then
		IntervalPerformanceTrackerAnalyticsModule.sendIntervalFPSStat(p1.statName, p1.interval, Payload)
	end
	if not IsShouldExcludeEventStream and p1.eventStreamName then
		IntervalPerformanceTrackerAnalyticsModule.logFPSMetrics(p1.eventStreamName, Payload)
	end
end