local Parent = script.Parent
local HostFlagsModule = require(script:FindFirstAncestor("IntervalPerformanceTracker").Parent.PlatformFlags.hostFlags)
local IntervalPerformanceTrackerModule = require(Parent.IntervalPerformanceTracker)
local CreateScrollIntervalTrackerModule = require(Parent.createScrollIntervalTracker)
local Frozen = table.freeze({
	"duration", "averageFPS", "framesCount", "longestFrameTime", "frameTimeAvgMs",
	"frameTimeStdDevMs", "frameTimeDistributionMs", "frameBuckets",
	"rawFrameTimesMs", "rawScrollPositionSamplesCsv"
})

return function(p1, p2, p3)
	-- upvalues: IntervalPerformanceTrackerModule (copy), Frozen (copy), HostFlagsModule (copy), CreateScrollIntervalTrackerModule (copy)
	local Flag = false
	
	local function _()
		-- upvalues: Flag (ref)
		return { scroll_type = if Flag then "warm" else "cold" }
	end
	
	return CreateScrollIntervalTrackerModule(function(_): boolean
		-- upvalues: IntervalPerformanceTrackerModule (upval), p1 (copy), Frozen (upval), Flag (ref), HostFlagsModule (upval)
		IntervalPerformanceTrackerModule.default.startTracking(p1, {
			isCountersEnabled = true,
			isEventStreamEnabled = true,
			metricsToTrack = Frozen,
			extraFields = { scroll_type = if Flag then "warm" else "cold" },
			sampleRate = HostFlagsModule().FIntScrollIntervalPerformanceTrackerSampleRate
		})
		Flag = true
		
		return true
	end, function(_)
		-- upvalues: IntervalPerformanceTrackerModule (upval), p1 (copy)
		IntervalPerformanceTrackerModule.default.stopAndLogTracking(p1)
	end, p2, p3)
end