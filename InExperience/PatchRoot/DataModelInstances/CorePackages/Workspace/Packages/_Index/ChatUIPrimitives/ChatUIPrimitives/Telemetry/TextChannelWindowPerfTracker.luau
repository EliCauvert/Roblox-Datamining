-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 3.5ms ]]

local Parent = script:FindFirstAncestor("ChatUIPrimitives").Parent
local TimeToInteractiveTracker = require(Parent.TimeToInteractiveTracker).TimeToInteractiveTracker
local IntervalPerformanceTracker = require(Parent.IntervalPerformanceTracker).IntervalPerformanceTracker
local List = { "duration", "averageFPS", "longestFrameTime" }
local TextChannelWindowPerfTrackingEnabled = game:DefineFastFlag("TextChannelWindowPerfTrackingEnabled", false)
local v1 = nil
local T = {}
local T1 = {}

local function toStatNameComponent(Text: string): string --[[ Line: 31 | Recovered 12 calls inlined by the compiler ]]
	return (string.gsub(Text, "[^%w_%-%.]", "_"))
end

local function isEnabled() --[[ Line: 35 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: v1 (ref), TextChannelWindowPerfTrackingEnabled (copy)
	return if v1 == nil then TextChannelWindowPerfTrackingEnabled else v1
end

local function sendIntervalName(Key: string): string --[[ Line: 68 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: toStatNameComponent (copy)
	return "TextChannelWindow_MessageSendToRenderInterval_" .. toStatNameComponent(Key)
end

local function receiveIntervalName(Key: string): string --[[ Line: 72 | Recovered 4 calls inlined by the compiler ]]
	-- upvalues: toStatNameComponent (copy)
	return "TextChannelWindow_MessageReceiveToRenderInterval_" .. toStatNameComponent(Key)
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
	startMountTTI = function(Str: string)
		-- upvalues: v1 (ref), TextChannelWindowPerfTrackingEnabled (copy), TimeToInteractiveTracker (ref), isEnabled (copy), toStatNameComponent (copy)
		if isEnabled() then
			TimeToInteractiveTracker.trackStart("TextChannelWindow_MountTTI_" .. toStatNameComponent(Str))
		end
	end,
	finishMountTTI = function(Str: string)
		-- upvalues: v1 (ref), TextChannelWindowPerfTrackingEnabled (copy), TimeToInteractiveTracker (ref), isEnabled (copy), toStatNameComponent (copy)
		if isEnabled() then
			TimeToInteractiveTracker.trackEnd("TextChannelWindow_MountTTI_" .. toStatNameComponent(Str))
		end
	end,
	startSendInterval = function(Id, Key: string)
		-- upvalues: v1 (ref), TextChannelWindowPerfTrackingEnabled (copy), T (ref), IntervalPerformanceTracker (ref), List (copy), isEnabled (copy), toStatNameComponent (copy), sendIntervalName (copy)
		if not isEnabled() then return end
		local Entry = T[Key]
		local Timestamp = if Entry == nil then 0 else Entry.timestamp or 0
		
		if Entry == nil or Entry.id == nil or not (os.clock() < Timestamp + 5) then
			T[Key] = { id = Id, timestamp = os.clock() }
			local SendIntervalNameResult: string = sendIntervalName(Key)
			IntervalPerformanceTracker:cancelTracking(SendIntervalNameResult)
			IntervalPerformanceTracker:startTracking(SendIntervalNameResult, nil, List, true, true)
		end
	end,
	startReceiveInterval = function(Id, Key: string)
		-- upvalues: v1 (ref), TextChannelWindowPerfTrackingEnabled (copy), T1 (ref), IntervalPerformanceTracker (ref), List (copy), isEnabled (copy), toStatNameComponent (copy), receiveIntervalName (copy)
		if not isEnabled() then return end
		local Entry = T1[Key]
		local Timestamp = if Entry == nil then 0 else Entry.timestamp or 0
		
		if Entry == nil or Entry.id == nil or not (os.clock() < Timestamp + 5) then
			T1[Key] = { id = Id, timestamp = os.clock() }
			local ReceiveIntervalNameResult: string = receiveIntervalName(Key)
			IntervalPerformanceTracker:cancelTracking(ReceiveIntervalNameResult)
			IntervalPerformanceTracker:startTracking(ReceiveIntervalNameResult, nil, List, true, true)
		end
	end,
	finishMessageIntervals = function(Id)
		-- upvalues: v1 (ref), TextChannelWindowPerfTrackingEnabled (copy), T (ref), IntervalPerformanceTracker (ref), T1 (ref), isEnabled (copy), toStatNameComponent (copy), sendIntervalName (copy), receiveIntervalName (copy)
		if not isEnabled() then return end
		for i, Value in T do
			if Value.id == Id then
				T[i] = {}
				IntervalPerformanceTracker:stopAndLogTracking(sendIntervalName(i))
			end
		end
		for i, Value1 in T1 do
			if Value1.id == Id then
				T1[i] = {}
				IntervalPerformanceTracker:stopAndLogTracking(receiveIntervalName(i))
			end
		end
	end,
	cancelForChannel = function(Key: string)
		-- upvalues: v1 (ref), TextChannelWindowPerfTrackingEnabled (copy), T (ref), IntervalPerformanceTracker (ref), T1 (ref), isEnabled (copy), toStatNameComponent (copy), sendIntervalName (copy), receiveIntervalName (copy)
		if not isEnabled() then return end
		if T[Key] then
			T[Key] = {}
			IntervalPerformanceTracker:cancelTracking(sendIntervalName(Key))
		end
		if T1[Key] then
			T1[Key] = {}
			IntervalPerformanceTracker:cancelTracking(receiveIntervalName(Key))
		end
	end,
	cancelAll = function()
		-- upvalues: T (ref), IntervalPerformanceTracker (ref), T1 (ref), toStatNameComponent (copy), sendIntervalName (copy), receiveIntervalName (copy)
		for i in T do
			IntervalPerformanceTracker:cancelTracking(sendIntervalName(i))
		end
		for i1 in T1 do
			IntervalPerformanceTracker:cancelTracking(receiveIntervalName(i1))
		end
		T = {}
		T1 = {}
	end
}