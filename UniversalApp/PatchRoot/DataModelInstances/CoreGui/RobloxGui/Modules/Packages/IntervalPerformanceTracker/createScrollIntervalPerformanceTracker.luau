local Parent = script.Parent
local HostFlagsModule = require(script:FindFirstAncestor("IntervalPerformanceTracker").Parent.PlatformFlags.hostFlags)
local IntervalPerformanceTrackerModule = require(Parent.IntervalPerformanceTracker)
local CreateScrollIntervalTrackerModule = require(Parent.createScrollIntervalTracker)
local Frozen = table.freeze({
	"duration", "averageFPS", "framesCount", "longestFrameTime", "frameTimeAvgMs",
	"frameTimeStdDevMs", "frameTimeDistributionMs", "frameBuckets",
	"rawFrameTimesMs", "rawScrollPositionSamplesCsv"
})

return function(p1, p2, p3, p4)
	-- upvalues: Frozen (copy), IntervalPerformanceTrackerModule (copy), HostFlagsModule (copy), CreateScrollIntervalTrackerModule (copy)
	local MetricsToTrack = if p4 and p4.metricsToTrack then p4.metricsToTrack else Frozen
	local NoP3 = not p4 or p4.isCountersEnabled == nil or p4.isCountersEnabled
	local NoP3_1 = not p4 or p4.isEventStreamEnabled == nil or p4.isEventStreamEnabled
	local NoP3_2 = not p4 or p4.shouldTrackScrollType == nil or p4.shouldTrackScrollType
	local ExtraFields = if p4 then p4.extraFields else nil
	local Flag = false
	
	local function _()
		-- upvalues: NoP3_2 (copy), ExtraFields (copy), Flag (ref)
		if NoP3_2 then
			local Copy = if ExtraFields then table.clone(ExtraFields) else {}
			Copy.scroll_type = if Flag then "warm" else "cold"
			
			return Copy
		else
			return ExtraFields
		end
	end
	
	return CreateScrollIntervalTrackerModule(function(_): boolean
		-- upvalues: IntervalPerformanceTrackerModule (upval), p1 (copy), MetricsToTrack (copy), NoP3 (copy), NoP3_1 (copy), NoP3_2 (copy), ExtraFields (copy), Flag (ref), HostFlagsModule (upval)
		local StartTrackingFunction: (any, any) -> () = IntervalPerformanceTrackerModule.default.startTracking
		local config = {
			metricsToTrack = MetricsToTrack,
			isCountersEnabled = NoP3,
			isEventStreamEnabled = NoP3_1
		}
		local ExtraFields1 = nil
		
		if NoP3_2 then
			local Copy = if ExtraFields then table.clone(ExtraFields) else {}
			Copy.scroll_type = if Flag then "warm" else "cold"
			ExtraFields1 = Copy
		else
			ExtraFields1 = ExtraFields
		end
		config.extraFields = ExtraFields1
		config.sampleRate = HostFlagsModule().FIntScrollIntervalPerformanceTrackerSampleRate
		StartTrackingFunction(p1, config)
		Flag = true
		
		return true
	end, function(_)
		-- upvalues: IntervalPerformanceTrackerModule (upval), p1 (copy)
		IntervalPerformanceTrackerModule.default.stopAndLogTracking(p1)
	end, p2, p3, if p4 then p4.scrollOptions else nil)
end