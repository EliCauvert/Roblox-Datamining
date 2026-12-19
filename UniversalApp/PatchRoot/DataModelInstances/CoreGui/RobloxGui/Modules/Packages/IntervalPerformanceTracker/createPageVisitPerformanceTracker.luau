local IntervalPerformanceTrackerModule = require(script.Parent.IntervalPerformanceTracker)
local Frozen = table.freeze({
	"duration",
	"averageFPS",
	"framesCount",
	"longestFrameTime",
	"frameBuckets"
})

return function()
	-- upvalues: IntervalPerformanceTrackerModule (copy), Frozen (copy)
	local v1 = nil
	
	return {
		visit = function(Text)
			-- upvalues: v1 (ref), IntervalPerformanceTrackerModule (upval), Frozen (upval)
			local v2: string = v1
			v1 = nil
			
			if v2 ~= nil then
				IntervalPerformanceTrackerModule.default.stopAndLogTracking(v2)
			end
			if Text ~= nil then
				local Text1 = "Page_" .. Text
				v1 = Text1
				IntervalPerformanceTrackerModule.default.startTracking(Text1, {
					isCountersEnabled = true,
					isEventStreamEnabled = false,
					sampleRate = 0,
					metricsToTrack = Frozen
				})
				
				return
			end
		end,
		stop = function()
			-- upvalues: v1 (ref), IntervalPerformanceTrackerModule (upval)
			local v2 = v1
			v1 = nil
			
			if v2 ~= nil then
				IntervalPerformanceTrackerModule.default.stopAndLogTracking(v2)
			end
		end
	}
end