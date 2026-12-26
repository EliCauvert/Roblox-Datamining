-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 2.3ms ]]

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatPerf = require(AppChat.Logger):new("AppChatPerf")
local IntervalPerformanceTracker = require(Parent.IntervalPerformanceTracker).IntervalPerformanceTracker
local AppChatPerfEventModule = require(AppChat.Telemetry.AppChatPerfEvent)
local AppChatPerfEventInfoModule = require(AppChat.Telemetry.AppChatPerfEventInfo)
local AppChatTTITrackerModule = require(AppChat.Telemetry.AppChatTTITracker)
local List = { "duration", "averageFPS", "longestFrameTime" }
local List1 = {
	"duration", "averageFPS", "framesCount", "longestFrameTime", "frameTimeAvgMs",
	"frameTimeStdDevMs", "frameTimeDistributionMs", "frameBuckets",
	"rawFrameTimesMs", "rawScrollPositionSamplesCsv"
}
local T = {}

local function canStartInterval(Key)
	-- upvalues: AppChatPerfEventInfoModule (copy), AppChatTTITrackerModule (copy)
	local ParentTTI = AppChatPerfEventInfoModule.getParentTTI(Key)
	local TTIPage = AppChatPerfEventInfoModule.getTTIPage(ParentTTI)
	
	if not AppChatTTITrackerModule.isInteractive(ParentTTI) then
		return false, TTIPage .. "_not_interactive"
	end
	local InteractiveTimestamp = AppChatTTITrackerModule.getInteractiveTimestamp(ParentTTI)
	
	if InteractiveTimestamp and os.clock() - InteractiveTimestamp < 0.5 then
		return false, TTIPage .. "_interactive_settling_delay"
	else
		return true, nil
	end
end

local function getMetricsToTrack(Key) --[[ Line: 73 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: AppChatPerfEventModule (copy), List1 (copy), List (copy)
	return if Key == AppChatPerfEventModule.ScrollConversationList or Key == AppChatPerfEventModule.ScrollMessageList then List1 else List
end

local Module = {
	start = function(Key, _, p1): boolean
		-- upvalues: AppChatPerfEventInfoModule (copy), canStartInterval (copy), AppChatPerf (copy), IntervalPerformanceTracker (copy), AppChatPerfEventModule (copy), List1 (copy), List (copy), T (copy), getMetricsToTrack (copy)
		local IntervalName = AppChatPerfEventInfoModule.getIntervalName(Key)
		local CanStartInterval, CanStartInterval2 = canStartInterval(Key)
		
		if CanStartInterval then
			AppChatPerf:debug("Interval Start: {}", IntervalName)
			IntervalPerformanceTracker:startTracking(IntervalName, nil, getMetricsToTrack(Key), true, true, nil, p1)
			T[Key] = true
			
			return true
		else
			AppChatPerf:debug("Perf start ignored: {} (reason={})", Key, CanStartInterval2 or "unknown")
			
			return false
		end
	end,
	finish = function(Key): boolean
		-- upvalues: AppChatPerfEventInfoModule (copy), T (copy), AppChatPerf (copy), IntervalPerformanceTracker (copy)
		local IntervalName = AppChatPerfEventInfoModule.getIntervalName(Key)
		
		if T[Key] then
			AppChatPerf:debug("Interval Stop: {}", IntervalName)
			IntervalPerformanceTracker:stopAndLogTracking(IntervalName)
			T[Key] = false
			
			return true
		else
			return false
		end
	end,
	cancel = function(Key): boolean
		-- upvalues: AppChatPerfEventInfoModule (copy), T (copy), AppChatPerf (copy), IntervalPerformanceTracker (copy)
		local IntervalName = AppChatPerfEventInfoModule.getIntervalName(Key)
		
		if T[Key] then
			AppChatPerf:debug("Interval Cancel: {}", IntervalName)
			IntervalPerformanceTracker:cancelTracking(IntervalName)
			T[Key] = false
			
			return true
		else
			return false
		end
	end,
	isActive = function(p1): boolean
		-- upvalues: T (copy)
		return T[p1] == true
	end,
	cancelIntervalsForTTI = function(p1, p2)
		-- upvalues: AppChatPerfEventInfoModule (copy), T (copy), AppChatPerf (copy), IntervalPerformanceTracker (copy)
		for _, Value in AppChatPerfEventInfoModule.getIntervalsForTTI(p1) do
			if T[Value] then
				local IntervalName = AppChatPerfEventInfoModule.getIntervalName(Value)
				AppChatPerf:debug("Canceling interval ({}): {}", p2, IntervalName)
				IntervalPerformanceTracker:cancelTracking(IntervalName)
				T[Value] = false
			end
		end
	end
}
AppChatTTITrackerModule.setOnConversationSwitch(function(p3)
	-- upvalues: Module (copy)
	Module.cancelIntervalsForTTI(p3, "conversation_switch")
end)

return Module