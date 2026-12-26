-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.5ms ]]

local Parent = script:FindFirstAncestor("IntervalPerformanceTracker").Parent
local ScrollIntervalTrackerModule = require(Parent.ScrollIntervalTracker)
local IntervalPerformanceTrackerModule = require(script.Parent.IntervalPerformanceTracker)
local IntervalPerformanceTrackerPerIntervalSampleRate = game:DefineFastFlag("IntervalPerformanceTrackerPerIntervalSampleRate", false)
local FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels = require(Parent.SharedFlags).FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels
game:DefineFastInt("ScrollIntervalPerformanceTrackerSampleRate", 1000)
local List = {
	"duration", "averageFPS", "framesCount", "longestFrameTime", "frameTimeAvgMs",
	"frameTimeStdDevMs", "frameTimeDistributionMs", "frameBuckets",
	"rawFrameTimesMs", "rawScrollPositionSamplesCsv"
}

return function(p1, p2, p3, p4)
	-- upvalues: List (copy), FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels (copy), IntervalPerformanceTrackerModule (copy), IntervalPerformanceTrackerPerIntervalSampleRate (copy), ScrollIntervalTrackerModule (copy)
	local MetricsToTrack = if p4 and p4.metricsToTrack then p4.metricsToTrack else List
	local NoP3 = not p4 or p4.countersEnabled == nil or p4.countersEnabled
	local NoP3_1 = not p4 or p4.eventStreamEnabled == nil or p4.eventStreamEnabled
	local ScrollOptions = if p4 then p4.scrollOptions else nil
	
	if FFlagAXIntervalPerformanceTrackerScrollLengthVelocityLabels and NoP3 then
		local Copy = table.clone(ScrollOptions or {})
		Copy.trackMotion = true
		ScrollOptions = Copy
	end
	local NoP3_2 = not p4 or p4.trackScrollType == nil or p4.trackScrollType
	local ExtraFields = if p4 then p4.extraFields else nil
	local Flag = false
	
	local function buildExtraFields() --[[ Line: 96 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Flag (ref), NoP3_2 (copy), ExtraFields (copy)
		local Warm: string = if Flag then "warm" else "cold"
		
		if not NoP3_2 then
			return ExtraFields
		end
		local T = {}
		
		if ExtraFields then
			for i, ExtraField in ExtraFields do
				T[i] = ExtraField
			end
		end
		T.scroll_type = Warm
		
		return T
	end
	
	return ScrollIntervalTrackerModule.createScrollIntervalTracker(function(_): boolean
		-- upvalues: IntervalPerformanceTrackerModule (upval), p1 (copy), MetricsToTrack (copy), NoP3 (copy), NoP3_1 (copy), Flag (ref), NoP3_2 (copy), ExtraFields (copy), p2 (copy), IntervalPerformanceTrackerPerIntervalSampleRate (upval), buildExtraFields (copy)
		local v1 = nil
		local ExtraFields1 = buildExtraFields()
		IntervalPerformanceTrackerModule:startTracking(p1, v1, MetricsToTrack, NoP3, NoP3_1, ExtraFields1, p2, if IntervalPerformanceTrackerPerIntervalSampleRate then game:GetFastInt("ScrollIntervalPerformanceTrackerSampleRate") else nil)
		Flag = true
		
		return true
	end, function(_, p5)
		-- upvalues: IntervalPerformanceTrackerModule (upval), p1 (copy)
		IntervalPerformanceTrackerModule:stopAndLogTracking(p1, p5)
	end, p2, p3, ScrollOptions)
end