-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.0ms ]]

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local IntervalPerformanceTracker = require(Parent.IntervalPerformanceTracker).IntervalPerformanceTracker
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local ExpChatPerfTracker = require(Parent.Lumberyak).Logger.new(nil, "ExpChatPerfTracker")
local ExpChatPerfEventConfigModule = require(script.Parent.ExpChatPerfEventConfig)
local EventTypes = ExpChatPerfEventConfigModule.EventTypes
local Events = ExpChatPerfEventConfigModule.Events
local EventConfig = ExpChatPerfEventConfigModule.EventConfig
local SocialLuaAnalyticsModule = require(Parent.SocialLuaAnalytics)
local ScrollIntervalTrackerModule = require(Parent.ScrollIntervalTracker)
local FFlagExpChatMigrateScrollIntervalTrackerModule = require(ChatUIPrimitives.Flags.FFlagExpChatMigrateScrollIntervalTracker)
local FFlagExpChatPerfTrackerTabNameModule = require(ChatUIPrimitives.Flags.FFlagExpChatPerfTrackerTabName)
local Module = {
	start = function(DebugName, p1, p2): boolean
		-- upvalues: EventConfig (copy), EventTypes (copy), TimeToInteractiveTracker (copy), FFlagExpChatPerfTrackerTabNameModule (copy), IntervalPerformanceTracker (copy), ExpChatPerfTracker (copy)
		local EventSetting = EventConfig[DebugName] or {}
		
		if EventSetting.type == EventTypes.TTI then
			EventSetting.onStart(p1)
			TimeToInteractiveTracker.trackStart(EventSetting.baseName)
			
			if FFlagExpChatPerfTrackerTabNameModule and p2 and p2.tabName then
				TimeToInteractiveTracker.updateMetadata(EventSetting.baseName, { page = p2.tabName })
			end
			return true
		else
			if EventSetting.type ~= EventTypes.Interval then
				ExpChatPerfTracker:warning(`ExpChatPerfTracker.start: unknown event type for event: {DebugName}`)
				
				return false
			end
			if not EventSetting.canStart(p1) then
				return false
			end
			IntervalPerformanceTracker:cancelTracking(EventSetting.name)
			EventSetting.onStart(p1)
			
			if FFlagExpChatPerfTrackerTabNameModule and p2 then
				IntervalPerformanceTracker:startTracking(EventSetting.name, nil, EventSetting.intervalMetrics, true, true, p2)
			else
				IntervalPerformanceTracker:startTracking(EventSetting.name, nil, EventSetting.intervalMetrics, true, true)
			end
			return true
		end
	end,
	finish = function(DebugName, p3, p4)
		-- upvalues: EventConfig (copy), EventTypes (copy), FFlagExpChatPerfTrackerTabNameModule (copy), TimeToInteractiveTracker (copy), ExpChatPerfTracker (copy), IntervalPerformanceTracker (copy)
		local EventSetting = EventConfig[DebugName] or {}
		
		if EventSetting.type == EventTypes.TTI then
			if not EventSetting.canFinish(p3) then return end
			if FFlagExpChatPerfTrackerTabNameModule and p4 and p4.tabName then
				TimeToInteractiveTracker.updateMetadata(EventSetting.baseName, { page = p4.tabName })
			end
			TimeToInteractiveTracker.trackEnd(EventSetting.baseName)
		else
			if EventSetting.type ~= EventTypes.Interval then
				ExpChatPerfTracker:warning(`ExpChatPerfTracker.finish: unknown event type for event: {DebugName}`)
				
				return
			end
			if not EventSetting.canFinish(p3) then return end
			if FFlagExpChatPerfTrackerTabNameModule and p4 then
				ExpChatPerfTracker:warning("Unable to update finished interval extra fields")
			end
			EventSetting.onFinish(p3)
			IntervalPerformanceTracker:stopAndLogTracking(EventSetting.name)
		end
	end,
	cancel = function(p5, p6)
		-- upvalues: EventConfig (copy), EventTypes (copy), TimeToInteractiveTracker (copy), IntervalPerformanceTracker (copy), ExpChatPerfTracker (copy)
		local EventSetting = EventConfig[p5] or {}
		
		if EventSetting.type == EventTypes.TTI then
			TimeToInteractiveTracker.resetEvent(EventSetting.baseName)
			
			return
		end
		if EventSetting.type == EventTypes.Interval then
			EventSetting.onFinish(p6)
			IntervalPerformanceTracker:cancelTracking(EventSetting.name)
		else
			ExpChatPerfTracker:warning(`ExpChatPerfTracker.cancel: unknown event type for event: {p5}`)
		end
	end
}

function Module.cancelAll()
	-- upvalues: EventConfig (copy), Module (copy)
	for i, _ in EventConfig do
		Module.cancel(i)
	end
end

Module.Events = Events

function Module.startChatWindowScrollInterval(DebugName, p7, p8, p9)
	-- upvalues: Module (copy), FFlagExpChatMigrateScrollIntervalTrackerModule (copy), ScrollIntervalTrackerModule (copy), SocialLuaAnalyticsModule (copy)
	local Data = { debugName = DebugName }
	
	local function v17(p10)
		-- upvalues: Module (upval), DebugName (copy), p9 (copy)
		return Module.start(DebugName, p10, p9)
	end
	
	local function v18(p10)
		-- upvalues: Module (upval), DebugName (copy)
		Module.finish(DebugName, p10)
	end
	
	if FFlagExpChatMigrateScrollIntervalTrackerModule then
		return ScrollIntervalTrackerModule.createScrollIntervalTracker(v17, v18, p7, p8, Data)
	else
		return SocialLuaAnalyticsModule.Performance.createScrollIntervalTracker(v17, v18, p7, p8, Data)
	end
end

return Module