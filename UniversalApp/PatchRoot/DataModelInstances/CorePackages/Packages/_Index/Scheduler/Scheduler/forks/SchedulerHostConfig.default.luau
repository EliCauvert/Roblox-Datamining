-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 7.3ms ]]

local Parent = script.Parent.Parent.Parent
local ReactGlobalsModule = require(Parent.ReactGlobals)
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Object = LuauPolyfillModule.Object
local SharedModule = require(Parent.Shared)
local Console = SharedModule.console
local ErrorToStringFunction = SharedModule.errorToString
local DescribeError = SharedModule.describeError
local SafeFlagsModule = require(Parent.SafeFlags)

local function GetCurrentTime(): number --[[ Line: 22 | Recovered 7 calls inlined by the compiler ]]
	return os.clock() * 1000
end

local SetTimeoutFunction = LuauPolyfillModule.setTimeout
local ClearTimeoutFunction = LuauPolyfillModule.clearTimeout
local Flag = false
local Callback = nil
local None = Object.None
local ReactSchedulerYieldInterval2 = SafeFlagsModule.createGetFInt("ReactSchedulerYieldInterval2", 15)
local DesiredFrameRate: number = SafeFlagsModule.createGetFInt("ReactSchedulerDesiredFrameRate", 60)()
local MinimumFrameRate: number = SafeFlagsModule.createGetFInt("ReactSchedulerMinFrameRate", 30)()
local DeferredWork = SafeFlagsModule.createGetFFlag("ReactSchedulerEnableDeferredWork")()
local HeartbeatFrameMarker = SafeFlagsModule.createGetFFlag("ReactSchedulerSetFrameMarkerOnHeartbeatEnd")()
local TargetMsByHeartbeatDelta = SafeFlagsModule.createGetFFlag("ReactSchedulerSetTargetMsByHeartbeatDelta")()
local NumberOfLookbackFrames = SafeFlagsModule.createGetFInt("ReactSchedulerNumberOfLookbackFrames", 1)()
local LookbackUseRingBuffer = SafeFlagsModule.createGetFFlag("ReactSchedulerLookbackUseRingBuffer")()
local Flag1 = false
local v1 = 0
local MinValue = 1000 / DesiredFrameRate
local MaxValue = 1000 / MinimumFrameRate
local ClampedValue: number = MinValue
local Value: number = ClampedValue
local HeartbeatConnection = nil
local Buffer = if LookbackUseRingBuffer then table.create(NumberOfLookbackFrames) else nil
local A = 1

local function resetFrameBudgets()
	-- upvalues: MinValue (ref), DesiredFrameRate (ref), MaxValue (ref), MinimumFrameRate (ref), ClampedValue (ref), Value (ref)
	MinValue = 1000 / DesiredFrameRate
	MaxValue = 1000 / MinimumFrameRate
	ClampedValue = MinValue
	Value = ClampedValue
end

local function createHeartbeatConnection() --[[ Line: 78 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: HeartbeatConnection (ref), NumberOfLookbackFrames (ref), LookbackUseRingBuffer (ref), Buffer (copy), A (ref), Value (ref), ClampedValue (ref), MinValue (ref), MaxValue (ref)
	if HeartbeatConnection then
		HeartbeatConnection:Disconnect()
	end
	HeartbeatConnection = game:GetService("RunService").Heartbeat:Connect(function(DeltaTime: number)
		-- upvalues: NumberOfLookbackFrames (upval), LookbackUseRingBuffer (upval), Buffer (upval), A (upval), Value (upval), ClampedValue (upval), MinValue (upval), MaxValue (upval)
		if NumberOfLookbackFrames > 1 then
			if LookbackUseRingBuffer then
				Buffer[A] = DeltaTime * 1000
				A = A % NumberOfLookbackFrames + 1
				local Total = 0
				local NumberOfLookbackFrames1: number = NumberOfLookbackFrames
				
				for i = 1, NumberOfLookbackFrames1 do
					if Buffer[i] == nil then
						NumberOfLookbackFrames1 = i - 1
						break
					else
						Total += Buffer[i]
					end
				end
				Value = Total / NumberOfLookbackFrames1
			else
				local NumberOfLookbackFrames2: number = NumberOfLookbackFrames
				Value = (Value * (NumberOfLookbackFrames2 - 1) + DeltaTime * 1000) / NumberOfLookbackFrames2
			end
			ClampedValue = math.clamp(Value, MinValue, MaxValue)
		else
			ClampedValue = math.clamp(DeltaTime * 1000, MinValue, MaxValue)
		end
	end)
end

if TargetMsByHeartbeatDelta then
	createHeartbeatConnection()
end
local function setFrameMarker()
	-- upvalues: v1 (ref), GetCurrentTime (copy)
	v1 = GetCurrentTime()
end

local ReactSchedulerYieldIntervalResult = ReactSchedulerYieldInterval2()
local v2 = 0

local function doesBudgetRemain(): boolean --[[ Line: 198 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: v1 (ref), ClampedValue (ref), ReactSchedulerYieldIntervalResult (ref), GetCurrentTime (copy)
	return ReactSchedulerYieldIntervalResult < ClampedValue - (GetCurrentTime() - v1)
end

local function performWorkUntilDeadline()
	-- upvalues: Callback (ref), v2 (ref), ReactSchedulerYieldIntervalResult (ref), DeferredWork (ref), HeartbeatFrameMarker (ref), Flag1 (ref), v1 (ref), ClampedValue (ref), Flag (ref), performWorkUntilDeadline (ref), setFrameMarker (copy), ReactGlobalsModule (copy), DescribeError (copy), ErrorToStringFunction (copy), GetCurrentTime (copy), doesBudgetRemain (copy)
	if Callback == nil then
		Flag = false
		
		return
	end
	local CurrentTime = GetCurrentTime()
	v2 = CurrentTime + ReactSchedulerYieldIntervalResult
	local Flag2 = true
	
	if DeferredWork and not HeartbeatFrameMarker and not Flag1 then
		v1 = CurrentTime
	end
	if HeartbeatFrameMarker and Flag1 and not doesBudgetRemain() then
		Flag2 = false
	end
	local function doWork()
		-- upvalues: Callback (upval), Flag2 (ref), CurrentTime (copy), Flag (upval), DeferredWork (upval), v1 (upval), ClampedValue (upval), ReactSchedulerYieldIntervalResult (upval), Flag1 (upval), performWorkUntilDeadline (upval), HeartbeatFrameMarker (upval), setFrameMarker (upval), GetCurrentTime (upval), doesBudgetRemain (upval)
		if Callback(Flag2, CurrentTime) then
			if DeferredWork then
				if doesBudgetRemain() then
					Flag1 = true
					task.defer(performWorkUntilDeadline)
				else
					Flag1 = false
					task.delay(0, performWorkUntilDeadline)
					
					if HeartbeatFrameMarker then
						task.defer(setFrameMarker)
					end
				end
			else
				task.delay(0, performWorkUntilDeadline)
			end
		else
			Flag = false
			Callback = nil
		end
		return nil
	end
	local Success = nil
	local Result = nil
	
	if ReactGlobalsModule.__YOLO__ then
		Result = doWork()
		Success = true
	else
		Success, Result = xpcall(doWork, DescribeError)
	end
	if not Success then
		task.delay(0, performWorkUntilDeadline)
		
		if HeartbeatFrameMarker then
			task.defer(setFrameMarker)
		end
		error(ErrorToStringFunction(Result))
	end
end

local function wrapPerformWorkWithCoroutine(Callback)
	local Thread = coroutine.create(function()
		-- upvalues: Callback (copy)
		while true do
			local Success, Result = pcall((coroutine.wrap(Callback)))
			coroutine.yield(Success, Result)
		end
	end)
	
	return function()
		-- upvalues: Thread (copy)
		local _, Result, Resumed3 = coroutine.resume(Thread)
		
		if not Result then
			error(Resumed3)
		end
	end
end

local PerformWorkUntilDeadline = performWorkUntilDeadline
local Thread = coroutine.create(function()
	-- upvalues: PerformWorkUntilDeadline (copy)
	while true do
		local Success, Result = pcall((coroutine.wrap(PerformWorkUntilDeadline)))
		coroutine.yield(Success, Result)
	end
end)

performWorkUntilDeadline = function()
	-- upvalues: Thread (copy)
	local _, Result, Resumed3 = coroutine.resume(Thread)
	
	if not Result then
		error(Resumed3)
	end
end

return {
	requestHostCallback = function(p1)
		-- upvalues: Callback (ref), Flag (ref), performWorkUntilDeadline (ref), HeartbeatFrameMarker (ref), setFrameMarker (copy)
		Callback = p1
		
		if not Flag then
			Flag = true
			task.delay(0, performWorkUntilDeadline)
			
			if HeartbeatFrameMarker then
				task.defer(setFrameMarker)
			end
		end
	end,
	cancelHostCallback = function()
		-- upvalues: Callback (ref)
		Callback = nil
	end,
	requestHostTimeout = function(Callback, p1)
		-- upvalues: None (ref), SetTimeoutFunction (copy), GetCurrentTime (copy)
		None = SetTimeoutFunction(function()
			-- upvalues: Callback (copy), GetCurrentTime (upval)
			Callback(GetCurrentTime())
		end, p1)
	end,
	cancelHostTimeout = function()
		-- upvalues: ClearTimeoutFunction (copy), None (ref), Object (copy)
		ClearTimeoutFunction(None)
		None = Object.None
	end,
	shouldYieldToHost = function(): boolean
		-- upvalues: v2 (ref), GetCurrentTime (copy)
		return v2 <= GetCurrentTime()
	end,
	requestPaint = function() end,
	getCurrentTime = GetCurrentTime,
	forceFrameRate = function(A: number)
		-- upvalues: Console (copy), ReactSchedulerYieldIntervalResult (ref)
		if A < 0 or A > 125 then
			Console.warn("forceFrameRate takes a positive int between 0 and 125, forcing frame rates higher than 125 fps is not supported")
			
			return
		end
		if A > 0 then
			ReactSchedulerYieldIntervalResult = math.floor(1000 / A)
		else
			ReactSchedulerYieldIntervalResult = 5
		end
	end,
	setSchedulerFlags = function(SchedulerFlags)
		-- upvalues: ReactSchedulerYieldIntervalResult (ref), DesiredFrameRate (ref), MinValue (ref), MaxValue (ref), MinimumFrameRate (ref), ClampedValue (ref), Value (ref), DeferredWork (ref), HeartbeatFrameMarker (ref), TargetMsByHeartbeatDelta (ref), HeartbeatConnection (ref), NumberOfLookbackFrames (ref), LookbackUseRingBuffer (ref), Buffer (copy), A (ref), createHeartbeatConnection (copy)
		if SchedulerFlags.yieldInterval ~= nil then
			ReactSchedulerYieldIntervalResult = SchedulerFlags.yieldInterval
		end
		if SchedulerFlags.desiredFrameRate ~= nil then
			DesiredFrameRate = SchedulerFlags.desiredFrameRate
			MinValue = 1000 / DesiredFrameRate
			MaxValue = 1000 / MinimumFrameRate
			ClampedValue = MinValue
			Value = ClampedValue
		end
		if SchedulerFlags.minimumFrameRate ~= nil then
			MinimumFrameRate = SchedulerFlags.minimumFrameRate
			MinValue = 1000 / DesiredFrameRate
			MaxValue = 1000 / MinimumFrameRate
			ClampedValue = MinValue
			Value = ClampedValue
		end
		if SchedulerFlags.deferredWork ~= nil then
			DeferredWork = SchedulerFlags.deferredWork
		end
		if SchedulerFlags.heartbeatFrameMarker ~= nil then
			HeartbeatFrameMarker = SchedulerFlags.heartbeatFrameMarker
		end
		if SchedulerFlags.targetMsByHeartbeatDelta ~= nil then
			TargetMsByHeartbeatDelta = SchedulerFlags.targetMsByHeartbeatDelta
			
			if SchedulerFlags.targetMsByHeartbeatDelta then
				createHeartbeatConnection()
			elseif HeartbeatConnection then
				HeartbeatConnection:Disconnect()
				HeartbeatConnection = nil
				ClampedValue = MinValue
			end
		end
		if SchedulerFlags.numberOfLookbackFrames ~= nil then
			NumberOfLookbackFrames = SchedulerFlags.numberOfLookbackFrames
		end
		if SchedulerFlags.lookbackUseRingBuffer ~= nil then
			LookbackUseRingBuffer = SchedulerFlags.lookbackUseRingBuffer
		end
	end,
	getSchedulerFlags = function()
		-- upvalues: ReactSchedulerYieldIntervalResult (ref), DesiredFrameRate (ref), MinimumFrameRate (ref), DeferredWork (ref), HeartbeatFrameMarker (ref), TargetMsByHeartbeatDelta (ref), NumberOfLookbackFrames (ref), LookbackUseRingBuffer (ref)
		return {
			yieldInterval = ReactSchedulerYieldIntervalResult,
			desiredFrameRate = DesiredFrameRate,
			minimumFrameRate = MinimumFrameRate,
			deferredWork = DeferredWork,
			heartbeatFrameMarker = HeartbeatFrameMarker,
			targetMsByHeartbeatDelta = TargetMsByHeartbeatDelta,
			numberOfLookbackFrames = NumberOfLookbackFrames,
			lookbackUseRingBuffer = LookbackUseRingBuffer
		}
	end
}