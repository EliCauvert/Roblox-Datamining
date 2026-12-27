local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local IntervalPerformanceTracker = require(Parent.IntervalPerformanceTracker).IntervalPerformanceTracker
local list = { "duration", "averageFPS", "longestFrameTime" }
local TextChannelWindowPerfTrackingEnabled = game:DefineFastFlag("TextChannelWindowPerfTrackingEnabled", false)
local v1 = nil
local t = {}
local t1 = {}

local function _(Text: string): string
	return (string.gsub(Text, "[^%w_%-%.]", "_"))
end

local _ = function()
	-- upvalues: v1 (ref), TextChannelWindowPerfTrackingEnabled (copy)
	return if v1 == nil then TextChannelWindowPerfTrackingEnabled else v1
end

local _ = function(Text: string): string
	return "TextChannelWindow_MessageSendToRenderInterval_" .. string.gsub(Text, "[^%w_%-%.]", "_")
end

local _ = function(Text: string): string
	return "TextChannelWindow_MessageReceiveToRenderInterval_" .. string.gsub(Text, "[^%w_%-%.]", "_")
end

return {
	withTrackers = function(p1, p2)
		-- upvalues: TimeToInteractiveTracker (ref), IntervalPerformanceTracker (ref)
		TimeToInteractiveTracker = p1
		IntervalPerformanceTracker = p2
	end,
	_setEnabledForTesting = function(p1)
		-- upvalues: v1 (ref)
		v1 = p1
	end,
	startMountTTI = function(Text: string)
		-- upvalues: v1 (ref), TextChannelWindowPerfTrackingEnabled (copy), TimeToInteractiveTracker (ref)
		if if v1 == nil then TextChannelWindowPerfTrackingEnabled else v1 then
			TimeToInteractiveTracker.trackStart("TextChannelWindow_MountTTI_" .. string.gsub(Text, "[^%w_%-%.]", "_"))
			
			return
		end
	end,
	finishMountTTI = function(Text: string)
		-- upvalues: v1 (ref), TextChannelWindowPerfTrackingEnabled (copy), TimeToInteractiveTracker (ref)
		if if v1 == nil then TextChannelWindowPerfTrackingEnabled else v1 then
			TimeToInteractiveTracker.trackEnd("TextChannelWindow_MountTTI_" .. string.gsub(Text, "[^%w_%-%.]", "_"))
			
			return
		end
	end,
	startSendInterval = function(Id, Text: string)
		-- upvalues: v1 (ref), TextChannelWindowPerfTrackingEnabled (copy), t (ref), IntervalPerformanceTracker (ref), list (copy)
		if not (if v1 == nil then TextChannelWindowPerfTrackingEnabled else v1) then return end
		local Entry = t[Text]
		local Timestamp = if Entry == nil then 0 else Entry.timestamp or 0
		
		if Entry == nil or Entry.id == nil or os.clock() >= Timestamp + 5 then
			t[Text] = { id = Id, timestamp = os.clock() }
			local Text1 = "TextChannelWindow_MessageSendToRenderInterval_" .. string.gsub(Text, "[^%w_%-%.]", "_")
			IntervalPerformanceTracker:cancelTracking(Text1)
			IntervalPerformanceTracker:startTracking(Text1, nil, list, true, true)
			
			return
		end
	end,
	startReceiveInterval = function(Id, Text: string)
		-- upvalues: v1 (ref), TextChannelWindowPerfTrackingEnabled (copy), t1 (ref), IntervalPerformanceTracker (ref), list (copy)
		if not (if v1 == nil then TextChannelWindowPerfTrackingEnabled else v1) then return end
		local Entry = t1[Text]
		local Timestamp = if Entry == nil then 0 else Entry.timestamp or 0
		
		if Entry == nil or Entry.id == nil or os.clock() >= Timestamp + 5 then
			t1[Text] = { id = Id, timestamp = os.clock() }
			local Text1 = "TextChannelWindow_MessageReceiveToRenderInterval_" .. string.gsub(Text, "[^%w_%-%.]", "_")
			IntervalPerformanceTracker:cancelTracking(Text1)
			IntervalPerformanceTracker:startTracking(Text1, nil, list, true, true)
			
			return
		end
	end,
	finishMessageIntervals = function(Id)
		-- upvalues: v1 (ref), TextChannelWindowPerfTrackingEnabled (copy), t (ref), IntervalPerformanceTracker (ref), t1 (ref)
		if not (if v1 == nil then TextChannelWindowPerfTrackingEnabled else v1) then return end
		for i, value in t do
			if value.id == Id then
				t[i] = {}
				IntervalPerformanceTracker:stopAndLogTracking("TextChannelWindow_MessageSendToRenderInterval_" .. string.gsub(i, "[^%w_%-%.]", "_"))
			end
		end
		for i1, value1 in t1 do
			if value1.id == Id then
				t1[i1] = {}
				IntervalPerformanceTracker:stopAndLogTracking("TextChannelWindow_MessageReceiveToRenderInterval_" .. string.gsub(i1, "[^%w_%-%.]", "_"))
			end
		end
	end,
	cancelForChannel = function(Text: string)
		-- upvalues: v1 (ref), TextChannelWindowPerfTrackingEnabled (copy), t (ref), IntervalPerformanceTracker (ref), t1 (ref)
		if not (if v1 == nil then TextChannelWindowPerfTrackingEnabled else v1) then return end
		if t[Text] then
			t[Text] = {}
			IntervalPerformanceTracker:cancelTracking("TextChannelWindow_MessageSendToRenderInterval_" .. string.gsub(Text, "[^%w_%-%.]", "_"))
		end
		if t1[Text] then
			t1[Text] = {}
			IntervalPerformanceTracker:cancelTracking("TextChannelWindow_MessageReceiveToRenderInterval_" .. string.gsub(Text, "[^%w_%-%.]", "_"))
		end
	end,
	cancelAll = function()
		-- upvalues: t (ref), IntervalPerformanceTracker (ref), t1 (ref)
		for i in t do
			IntervalPerformanceTracker:cancelTracking("TextChannelWindow_MessageSendToRenderInterval_" .. string.gsub(i, "[^%w_%-%.]", "_"))
		end
		for i1 in t1 do
			IntervalPerformanceTracker:cancelTracking("TextChannelWindow_MessageReceiveToRenderInterval_" .. string.gsub(i1, "[^%w_%-%.]", "_"))
		end
		t = {}
		t1 = {}
	end
}