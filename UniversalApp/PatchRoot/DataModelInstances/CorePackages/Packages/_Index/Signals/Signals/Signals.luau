-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 30.8ms ]]

local Parent = script.Parent.Parent
local SignalsSchedulerModule = require(Parent.SignalsScheduler)
local SignalsFlagsModule = require(Parent.SignalsFlags)
local SignalsEffectCleanup = SignalsFlagsModule.SignalsEffectCleanup
local SignalsCompactSignal = SignalsFlagsModule.SignalsCompactSignal
local SignalsCompactComputed = SignalsFlagsModule.SignalsCompactComputed
local SignalsCompactEffect = SignalsFlagsModule.SignalsCompactEffect
local FlushFunction = SignalsSchedulerModule.flush
local ScheduleFunction = SignalsSchedulerModule.schedule
local CallUserSpaceModule = require(script.Parent.callUserSpace)
local ShowInternals = false
local WarnScopelessReads = false
local Count = 0
local Meta = setmetatable({}, { __mode = "k" })

local function Report(Message)
	warn(Message)
end

local function noop() end

local function noopReturningZero(): number
	return 0
end

local OnSignalSet = noop
local OnSignalNotify = noop
local BeginComputedEval = noopReturningZero
local EndComputedEval = noop
local BeginEffectRun = noopReturningZero
local EndEffectRun = noop
local HasNextEntry = false
local Frozen = table.freeze({ __mode = "k" })

local function createWeakSet(p1) --[[ Line: 119 | Recovered 11 calls inlined by the compiler ]]
	-- upvalues: Frozen (copy)
	return (setmetatable(p1, Frozen))
end

local function defaultEquals(p1, p2): boolean
	return p1 == p2
end

local T = {}

local function reportScopelessRead() --[[ Line: 135 | Recovered 6 calls inlined by the compiler ]]
	-- upvalues: T (copy), Report (ref)
	local DebugInfo, DebugInfo2 = debug.info(4, "sl")
	local Text: string = `{tostring(DebugInfo)}:{tostring(DebugInfo2)}`
	
	if T[Text] == nil then
		T[Text] = true
		Report(`Signals: a source was read without naming a scope at {Text}, so nothing re-runs when it changes`)
	end
end

local function handleError(p1, ...)
	if not p1 then
		error((...))
	end
end

local function handleScopeValidation(Callback: () -> (), Success, ...)
	-- upvalues: handleError (copy)
	Callback()
	handleError(Success, ...)
	
	return ...
end

local function callUserSpaceWithScopeValidation(p1, Callback)
	-- upvalues: handleScopeValidation (copy), CallUserSpaceModule (copy)
	local Flag = true
	
	return handleScopeValidation(function()
		-- upvalues: Flag (ref)
		Flag = false
	end, pcall(CallUserSpaceModule, p1, function(p2)
		-- upvalues: Flag (ref), Callback (copy)
		if not Flag then
			error("attempted to use scope beyond scope's lifetime")
		end
		return Callback(p2)
	end))
end

local SignalsValidationEnabled = _G.__SIGNALS_VALIDATION_ENABLED__ or _G.__DEV__
local Callback = if SignalsValidationEnabled then callUserSpaceWithScopeValidation else CallUserSpaceModule

local function evaluateWithScope(p1, Scope)
	-- upvalues: WarnScopelessReads (ref), Callback (copy), Count (ref)
	if not WarnScopelessReads then
		return Callback(p1, Scope)
	end
	Count += 1
	local Success, Result = xpcall(function()
		-- upvalues: Callback (upval), p1 (copy), Scope (copy)
		return Callback(p1, Scope)
	end, debug.traceback)
	Count -= 1
	
	if not Success then
		error(Result, 0)
	end
	return Result
end

local function createSignal(Value, p1, Name, p2)
	-- upvalues: defaultEquals (copy), ShowInternals (ref), CallUserSpaceModule (copy), Frozen (copy), WarnScopelessReads (ref), Count (ref), T (copy), Report (ref), HasNextEntry (ref), OnSignalNotify (ref), OnSignalSet (ref), FlushFunction (copy), Meta (copy), createWeakSet (copy), reportScopelessRead (copy)
	local Flag = false
	local ClockTime = 0
	local Value1 = nil
	local Tbl = nil
	local DefaultEquals = if p1 == nil then defaultEquals else p1
	local Data = if ShowInternals then { version = 0, name = Name, value = Value } else nil
	
	local function ensureInitialized()
		-- upvalues: Flag (ref), Value1 (ref), Value (copy), CallUserSpaceModule (upval), ClockTime (ref), Tbl (ref), Frozen (upval), Data (copy), createWeakSet (upval)
		if not Flag then
			Flag = true
			Value1 = if typeof(Value) == "function" then CallUserSpaceModule(Value) else Value
			ClockTime = os.clock()
			Tbl = createWeakSet({})
			
			if Data then
				Data.version = ClockTime
				Data.value = Value1
				Data.observers = Tbl
			end
		end
	end
	
	local function source(Key, p3)
		-- upvalues: Tbl (ref), ClockTime (ref)
		if Key == nil then
			return ClockTime
		end
		if p3 then
			Tbl[Key] = nil
		else
			Tbl[Key] = true
		end
		return 0
	end
	
	local function connectToScope(Callback) --[[ Line: 249 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: source (copy), Tbl (ref), WarnScopelessReads (upval), Count (upval), T (upval), Report (upval), reportScopelessRead (upval)
		if Callback then
			local CallbackResult = Callback(source)
			
			if CallbackResult ~= nil then
				Tbl[CallbackResult] = true
			end
		elseif Callback == nil and WarnScopelessReads and Count > 0 then
			reportScopelessRead()
		end
	end
	
	local function notifyObservers()
		-- upvalues: HasNextEntry (upval), Tbl (ref), OnSignalNotify (upval)
		if HasNextEntry then
			local Count = 0
			
			for i in Tbl do
				i()
				Count += 1
			end
			OnSignalNotify(Count)
		else
			for i1 in Tbl do
				i1()
			end
		end
		table.clear(Tbl)
	end
	
	local function getter(p3)
		-- upvalues: ensureInitialized (copy), source (copy), Tbl (ref), WarnScopelessReads (upval), Count (upval), T (upval), Report (upval), Value1 (ref), connectToScope (copy)
		ensureInitialized()
		connectToScope(p3)
		return Value1
	end
	
	local function setter(p3)
		-- upvalues: ensureInitialized (copy), CallUserSpaceModule (upval), Value1 (ref), DefaultEquals (copy), HasNextEntry (upval), OnSignalSet (upval), ClockTime (ref), Data (copy), notifyObservers (copy), p2 (copy), FlushFunction (upval)
		ensureInitialized()
		local CallUserSpaceModuleResult = if typeof(p3) == "function" then CallUserSpaceModule(p3, Value1) else p3
		
		if not CallUserSpaceModule(DefaultEquals, Value1, CallUserSpaceModuleResult) then
			if HasNextEntry then
				OnSignalSet()
			end
			Value1 = CallUserSpaceModuleResult
			ClockTime = os.clock()
			
			if Data then
				Data.version = ClockTime
				Data.value = Value1
			end
			notifyObservers()
			
			if p2 == nil or p2.flushOnSet ~= false then
				FlushFunction()
			end
		end
	end
	
	if Data then
		Meta[getter] = Data
	end
	return getter, setter
end

local function ensureCompactInitialized(Entry)
	-- upvalues: CallUserSpaceModule (copy), Frozen (copy), createWeakSet (copy)
	if not Entry[1] then
		Entry[1] = true
		local Entry1 = Entry[5]
		Entry[2] = if typeof(Entry1) == "function" then CallUserSpaceModule(Entry1) else Entry1
		Entry[5] = nil
		Entry[3] = os.clock()
		local Entry2 = Entry[9]
		
		if Entry2 then
			Entry[4] = createWeakSet({})
			Entry2.version = Entry[3]
			Entry2.value = Entry[2]
			Entry2.observers = Entry[4]
		end
	end
end

local function compactObservers(Entry)
	-- upvalues: Frozen (copy), createWeakSet (copy)
	local Entry1 = Entry[4]
	
	if Entry1 == nil then
		Entry1 = createWeakSet({})
		Entry[4] = Entry1
	end
	return Entry1
end

local function compactSource(Entry)
	-- upvalues: Frozen (copy), createWeakSet (copy)
	local Entry1 = Entry[7]
	
	if Entry1 then
		return Entry1
	else
		local function source(Key, p3)
			-- upvalues: Entry (copy), Frozen (upval), createWeakSet (upval)
			if Key == nil then
				return Entry[3]
			end
			if p3 then
				local v1 = Entry[4]
				
				if v1 then
					v1[Key] = nil
				end
			else
				local v2 = Entry[4]
				
				if v2 == nil then
					v2 = createWeakSet({})
					Entry[4] = v2
				end
				v2[Key] = true
			end
			return 0
		end
		
		Entry[7] = source
		
		return source
	end
end

local function connectCompactToScope(Entry, Callback) --[[ Line: 385 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: Frozen (copy), WarnScopelessReads (ref), Count (ref), T (copy), Report (ref), reportScopelessRead (copy), createWeakSet (copy)
	if Callback then
		local Entry1 = Entry[7]
		local Entry2 = nil
		
		if Entry1 then
			Entry2 = Entry1
		else
			local function source(Key, p3)
				-- upvalues: Entry (copy), Frozen (upval)
				if Key == nil then
					return Entry[3]
				end
				if p3 then
					local v1 = Entry[4]
					
					if v1 then
						v1[Key] = nil
					end
				else
					local v2 = Entry[4]
					
					if v2 == nil then
						v2 = createWeakSet({})
						Entry[4] = v2
					end
					v2[Key] = true
				end
				return 0
			end
			
			Entry[7] = source
			Entry2 = source
		end
		local CallbackResult = Callback(Entry2)
		
		if CallbackResult ~= nil then
			local Entry3 = Entry[4]
			
			if Entry3 == nil then
				Entry3 = createWeakSet({})
				Entry[4] = Entry3
			end
			Entry3[CallbackResult] = true
		end
	elseif Callback == nil and WarnScopelessReads and Count > 0 then
		reportScopelessRead()
	end
end

local function notifyCompactObservers(Entry)
	-- upvalues: HasNextEntry (ref), OnSignalNotify (ref)
	local Entry1 = Entry[4]
	local Count = 0
	
	if Entry1 then
		for i in Entry1 do
			i()
			Count += 1
		end
		table.clear(Entry1)
	end
	if HasNextEntry then
		OnSignalNotify(Count)
	end
end

local function createCompactSignal(Value, p3, Name, p4)
	-- upvalues: ShowInternals (ref), defaultEquals (copy), ensureCompactInitialized (copy), Frozen (copy), WarnScopelessReads (ref), Count (ref), T (copy), Report (ref), CallUserSpaceModule (copy), HasNextEntry (ref), OnSignalSet (ref), notifyCompactObservers (copy), FlushFunction (copy), Meta (copy), reportScopelessRead (copy), createWeakSet (copy), connectCompactToScope (copy)
	local Data = if ShowInternals then { version = 0, name = Name, value = Value } else nil
	local ClockTimes = {
		false, nil, 0, nil, Value, if p3 == nil then defaultEquals else p3, nil, p4,
		Data
	}
	
	local function getter(p5)
		-- upvalues: ensureCompactInitialized (upval), ClockTimes (copy), Frozen (upval), WarnScopelessReads (upval), Count (upval), T (upval), Report (upval), reportScopelessRead (upval), createWeakSet (upval), connectCompactToScope (upval)
		ensureCompactInitialized(ClockTimes)
		connectCompactToScope(ClockTimes, p5)
		return ClockTimes[2]
	end
	
	local function setter(p5)
		-- upvalues: ensureCompactInitialized (upval), ClockTimes (copy), CallUserSpaceModule (upval), HasNextEntry (upval), OnSignalSet (upval), Data (copy), notifyCompactObservers (upval), FlushFunction (upval)
		ensureCompactInitialized(ClockTimes)
		local ClockTime = ClockTimes[2]
		local CallUserSpaceModuleResult = if typeof(p5) == "function" then CallUserSpaceModule(p5, ClockTime) else p5
		
		if not CallUserSpaceModule(ClockTimes[6], ClockTime, CallUserSpaceModuleResult) then
			if HasNextEntry then
				OnSignalSet()
			end
			ClockTimes[2] = CallUserSpaceModuleResult
			ClockTimes[3] = os.clock()
			
			if Data then
				Data.version = ClockTimes[3]
				Data.value = CallUserSpaceModuleResult
			end
			notifyCompactObservers(ClockTimes)
			local ClockTime1 = ClockTimes[8]
			
			if ClockTime1 == nil or ClockTime1.flushOnSet ~= false then
				FlushFunction()
			end
		end
	end
	
	if Data then
		Meta[getter] = Data
	end
	return getter, setter
end

local function createComputed(p3, p4, Name)
	-- upvalues: defaultEquals (copy), ShowInternals (ref), HasNextEntry (ref), evaluateWithScope (copy), BeginComputedEval (ref), EndComputedEval (ref), Frozen (copy), CallUserSpaceModule (copy), WarnScopelessReads (ref), Count (ref), T (copy), Report (ref), Meta (copy), createWeakSet (copy), reportScopelessRead (copy)
	local Flag = false
	local Flag1 = false
	local A = 0
	local ClockTime = 0
	local Value = nil
	local T1 = nil
	local Tbl = nil
	local DefaultEquals = if p4 == nil then defaultEquals else p4
	local Data = if ShowInternals then { version = 0, name = Name } else nil
	
	local function notifyObservers() --[[ Line: 477 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: Tbl (ref)
		for i in Tbl do
			i()
		end
		table.clear(Tbl)
	end
	
	local function observer()
		-- upvalues: Flag1 (ref), Tbl (ref), notifyObservers (copy)
		if not Flag1 then
			Flag1 = true
			notifyObservers()
		end
	end
	
	local function scope(Key)
		-- upvalues: T1 (ref), observer (copy)
		T1[Key] = true
		
		return observer
	end
	
	local function evaluate()
		-- upvalues: HasNextEntry (upval), evaluateWithScope (upval), p3 (copy), scope (copy), BeginComputedEval (upval), EndComputedEval (upval)
		if not HasNextEntry then
			return evaluateWithScope(p3, scope)
		end
		local BeginComputedEvalResult = BeginComputedEval()
		local Success, Result = xpcall(function()
			-- upvalues: evaluateWithScope (upval), p3 (upval), scope (upval)
			return evaluateWithScope(p3, scope)
		end, debug.traceback)
		EndComputedEval(BeginComputedEvalResult)
		
		if not Success then
			error(Result, 0)
		end
		return Result
	end
	
	local function ensureInitialized()
		-- upvalues: Flag (ref), Tbl (ref), Frozen (upval), T1 (ref), Value (ref), evaluate (copy), ClockTime (ref), A (ref), Data (copy), createWeakSet (upval)
		if not Flag then
			Flag = true
			Tbl = createWeakSet({})
			T1 = {}
			Value = evaluate()
			ClockTime = os.clock()
			A = ClockTime
			
			if Data then
				Data.version = ClockTime
				Data.value = Value
			end
		end
	end
	
	local function disconnectSources() --[[ Line: 526 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: T1 (ref), observer (copy)
		for i in T1 do
			i(observer, true)
		end
		table.clear(T1)
	end
	
	local function flushNotifications()
		-- upvalues: Flag1 (ref), T1 (ref), ClockTime (ref), observer (copy), evaluate (copy), CallUserSpaceModule (upval), DefaultEquals (copy), Value (ref), A (ref), Data (copy), disconnectSources (copy)
		if Flag1 then
			Flag1 = false
			
			for i in T1 do
				local v1 = i()
				
				if ClockTime < v1 then
					disconnectSources()
					local EvaluateResult = evaluate()
					ClockTime = os.clock()
					
					if not CallUserSpaceModule(DefaultEquals, Value, EvaluateResult) then
						Value = EvaluateResult
						A = ClockTime
						
						if Data then
							Data.version = ClockTime
							Data.value = Value
						end
					end
					return
				end
			end
			for i1 in T1 do
				i1(observer)
			end
		end
	end
	
	local function source(Key, p5)
		-- upvalues: Tbl (ref), flushNotifications (copy), A (ref)
		if Key == nil then
			flushNotifications()
			
			return A
		end
		if p5 then
			Tbl[Key] = nil
		else
			Tbl[Key] = true
		end
		return 0
	end
	
	local function connectToScope(Callback) --[[ Line: 573 | Recovered 1 call inlined by the compiler ]]
		-- upvalues: source (copy), Tbl (ref), WarnScopelessReads (upval), Count (upval), T (upval), Report (upval), reportScopelessRead (upval)
		if Callback then
			local CallbackResult = Callback(source)
			
			if CallbackResult ~= nil then
				Tbl[CallbackResult] = true
			end
		elseif Callback == nil and WarnScopelessReads and Count > 0 then
			reportScopelessRead()
		end
	end
	
	local function getter(p5)
		-- upvalues: ensureInitialized (copy), flushNotifications (copy), source (copy), Tbl (ref), WarnScopelessReads (upval), Count (upval), T (upval), Report (upval), Value (ref), connectToScope (copy)
		ensureInitialized()
		flushNotifications()
		connectToScope(p5)
		return Value
	end
	
	if Data then
		Meta[getter] = Data
	end
	return getter
end

local function addSourceToSlot(Keys, Key, Key1) --[[ Line: 608 | Recovered 2 calls inlined by the compiler ]]
	local Callback = Keys[Key]
	
	if Callback == nil then
		Keys[Key] = Key1
		
		return
	end
	if Callback ~= Key1 then
		if type(Callback) == "function" then
			Keys[Key] = { [Callback] = true, [Key1] = true }
			
			return
		end
		Callback[Key1] = true
	end
end

local function disconnectSourceSlot(ClockTimes, A, Obs)
	local Callback: (any, any) -> () = ClockTimes[A]
	
	if Callback ~= nil then
		if type(Callback) == "function" then
			Callback(Obs, true)
			ClockTimes[A] = nil
			
			return
		end
		for i in Callback do
			i(Obs, true)
		end
		table.clear(Callback)
	end
end

local function notifyCompactComputedObservers(Entry) --[[ Line: 649 | Recovered 2 calls inlined by the compiler ]]
	local Entry1 = Entry[7]
	
	if Entry1 then
		for i in Entry1 do
			i()
		end
		table.clear(Entry1)
	end
end

local function markCompactComputedStale(Entry) --[[ Line: 659 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: notifyCompactComputedObservers (copy)
	if not Entry[4] then
		Entry[4] = true
		notifyCompactComputedObservers(Entry)
	end
end

local function evaluateCompactComputed(Entry)
	-- upvalues: HasNextEntry (ref), evaluateWithScope (copy), BeginComputedEval (ref), EndComputedEval (ref), notifyCompactComputedObservers (copy), addSourceToSlot (copy), markCompactComputedStale (copy)
	local Entry1: (any) -> any = Entry[9]
	
	if Entry1 == nil then
		local function v127()
			-- upvalues: Entry (copy), notifyCompactComputedObservers (upval), markCompactComputedStale (upval)
			markCompactComputedStale(Entry)
		end
		
		Entry1 = function(Key)
			-- upvalues: Entry (copy), v127 (copy), addSourceToSlot (upval)
			addSourceToSlot(Entry, 6, Key)
			return v127
		end
		
		Entry[8] = v127
		Entry[9] = Entry1
	end
	local Entry2 = Entry[5]
	
	if not HasNextEntry then
		return evaluateWithScope(Entry2, Entry1)
	end
	local BeginComputedEvalResult = BeginComputedEval()
	local Success, Result = xpcall(function()
		-- upvalues: evaluateWithScope (upval), Entry2 (copy), Entry1 (ref)
		return evaluateWithScope(Entry2, Entry1)
	end, debug.traceback)
	EndComputedEval(BeginComputedEvalResult)
	
	if not Success then
		error(Result, 0)
	end
	return Result
end

local function ensureCompactComputedInitialized(Entry) --[[ Line: 694 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: evaluateCompactComputed (copy)
	if Entry[1] < 0 then
		Entry[1] = 0
		local EvaluateCompactComputedResult = evaluateCompactComputed(Entry)
		local ClockTime = os.clock()
		Entry[2] = EvaluateCompactComputedResult
		Entry[1] = ClockTime
		Entry[3] = ClockTime
		local Entry1 = Entry[12]
		
		if Entry1 then
			Entry1.version = ClockTime
			Entry1.value = EvaluateCompactComputedResult
		end
	end
end

local function flushCompactComputed(Entry)
	-- upvalues: disconnectSourceSlot (copy), evaluateCompactComputed (copy), CallUserSpaceModule (copy)
	if not Entry[4] then return end
	Entry[4] = false
	local Callback = Entry[6]
	local Entry1 = Entry[1]
	local Flag = false
	
	if type(Callback) == "function" then
		Flag = Entry1 < Callback()
	elseif Callback ~= nil then
		for i in Callback do
			if Entry1 < i() then
				Flag = true
				break
			end
		end
	end
	if Flag then
		disconnectSourceSlot(Entry, 6, Entry[8])
		local EvaluateCompactComputedResult = evaluateCompactComputed(Entry)
		local ClockTime = os.clock()
		Entry[1] = ClockTime
		local Entry2 = Entry[11]
		
		if not (if Entry2 == nil then Entry[2] == EvaluateCompactComputedResult else CallUserSpaceModule(Entry2, Entry[2], EvaluateCompactComputedResult)) then
			Entry[2] = EvaluateCompactComputedResult
			Entry[3] = ClockTime
			local Entry4 = Entry[12]
			
			if Entry4 then
				Entry4.version = ClockTime
				Entry4.value = EvaluateCompactComputedResult
			end
		end
	else
		local Entry3 = Entry[8]
		
		if type(Callback) == "function" then
			Callback(Entry3)
			
			return
		end
		if Callback ~= nil then
			for i1 in Callback do
				i1(Entry3)
			end
		end
	end
end

local function compactComputedObservers(Entry)
	-- upvalues: Frozen (copy), createWeakSet (copy)
	local Entry1 = Entry[7]
	
	if Entry1 == nil then
		Entry1 = createWeakSet({})
		Entry[7] = Entry1
	end
	return Entry1
end

local function compactComputedSource(Entry)
	-- upvalues: Frozen (copy), flushCompactComputed (copy), createWeakSet (copy)
	local Entry1 = Entry[10]
	
	if Entry1 then
		return Entry1
	else
		local function source(Key, p5)
			-- upvalues: Entry (copy), Frozen (upval), flushCompactComputed (upval), createWeakSet (upval)
			if Key == nil then
				flushCompactComputed(Entry)
				
				return Entry[3]
			end
			if p5 then
				local v2 = Entry[7]
				
				if v2 then
					v2[Key] = nil
				end
			else
				local v3 = Entry[7]
				
				if v3 == nil then
					v3 = createWeakSet({})
					Entry[7] = v3
				end
				v3[Key] = true
			end
			return 0
		end
		
		Entry[10] = source
		
		return source
	end
end

local function connectCompactComputedToScope(Entry, Callback)
	-- upvalues: Frozen (copy), flushCompactComputed (copy), WarnScopelessReads (ref), Count (ref), T (copy), Report (ref), reportScopelessRead (copy), createWeakSet (copy)
	if Callback then
		local Entry1 = Entry[10]
		local Entry2 = nil
		
		if Entry1 then
			Entry2 = Entry1
		else
			local function source(Key, p5)
				-- upvalues: Entry (copy), Frozen (upval), flushCompactComputed (upval)
				if Key == nil then
					flushCompactComputed(Entry)
					
					return Entry[3]
				end
				if p5 then
					local v2 = Entry[7]
					
					if v2 then
						v2[Key] = nil
					end
				else
					local v3 = Entry[7]
					
					if v3 == nil then
						v3 = createWeakSet({})
						Entry[7] = v3
					end
					v3[Key] = true
				end
				return 0
			end
			
			Entry[10] = source
			Entry2 = source
		end
		local CallbackResult = Callback(Entry2)
		
		if CallbackResult ~= nil then
			local Entry3 = Entry[7]
			
			if Entry3 == nil then
				Entry3 = createWeakSet({})
				Entry[7] = Entry3
			end
			Entry3[CallbackResult] = true
		end
	elseif Callback == nil and WarnScopelessReads and Count > 0 then
		reportScopelessRead()
	end
end

local function createCompactComputed(p5, p6, Name)
	-- upvalues: ShowInternals (ref), evaluateCompactComputed (copy), flushCompactComputed (copy), Frozen (copy), WarnScopelessReads (ref), Count (ref), T (copy), Report (ref), Meta (copy), reportScopelessRead (copy), ensureCompactComputedInitialized (copy), createWeakSet (copy)
	local Data = if ShowInternals then { version = 0, name = Name } else nil
	local List = nil
	List = if p6 == nil and Data == nil then {
		-1, nil, 0, false, p5, nil, nil, nil, nil, nil
	} else {
		-1, nil, 0, false, p5, nil, nil, nil, nil, nil, p6, Data
	}
	
	local function getter(Callback)
		-- upvalues: List (ref), evaluateCompactComputed (upval), flushCompactComputed (upval), Frozen (upval), WarnScopelessReads (upval), Count (upval), T (upval), Report (upval), reportScopelessRead (upval), ensureCompactComputedInitialized (upval), createWeakSet (upval)
		if List[1] < 0 then
			local ClockTimes = List
			ensureCompactComputedInitialized(ClockTimes)
		elseif List[4] then
			flushCompactComputed(List)
		end
		if Callback then
			local Item = List[10]
			
			if not Item then
				local Sources = List
				local Source = Sources[10]
				
				if Source then
					Item = Source
				else
					local function source(Key, p7)
						-- upvalues: Sources (copy), Frozen (upval), flushCompactComputed (upval)
						if Key == nil then
							flushCompactComputed(Sources)
							
							return Sources[3]
						end
						if p7 then
							local v2 = Sources[7]
							
							if v2 then
								v2[Key] = nil
							end
						else
							local v3 = Sources[7]
							
							if v3 == nil then
								v3 = createWeakSet({})
								Sources[7] = v3
							end
							v3[Key] = true
						end
						return 0
					end
					
					Sources[10] = source
					Item = source
				end
			end
			local CallbackResult = Callback(Item)
			
			if CallbackResult ~= nil then
				local Item1 = List[7]
				
				if not Item1 then
					local List1 = List
					Item1 = List1[7]
					
					if Item1 == nil then
						Item1 = createWeakSet({})
						List1[7] = Item1
					end
				end
				Item1[CallbackResult] = true
			end
		elseif Callback == nil and WarnScopelessReads and Count > 0 and WarnScopelessReads and Count > 0 then
			reportScopelessRead()
		end
		return List[2]
	end
	
	if Data then
		Meta[getter] = Data
	end
	return getter
end

local function createEffect(p5, Callback, p6)
	-- upvalues: HasNextEntry (ref), BeginEffectRun (ref), evaluateWithScope (copy), EndEffectRun (ref), SignalsEffectCleanup (copy), ScheduleFunction (copy)
	local Flag = false
	local Flag1 = false
	local Flag2 = false
	local ClockTime = 0
	local v2 = nil
	local Tbl = {}
	local Observer = nil
	
	local function runCleanup() --[[ Line: 859 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: v2 (ref), p6 (copy)
		if v2 then
			local v3 = v2
			v2 = nil
			local Success, Result = xpcall(v3, debug.traceback)
			
			if not Success then
				warn(`Signals: effect cleanup errored{if p6 then ` in '{p49}'` else ""}: {Result}`)
			end
		end
	end
	
	local function disconnectSources() --[[ Line: 872 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Tbl (copy), Observer (ref)
		for i in Tbl do
			i(Observer, true)
		end
		table.clear(Tbl)
	end
	
	local function dispose()
		-- upvalues: Flag2 (ref), v2 (ref), p6 (copy), Tbl (copy), Observer (ref), runCleanup (copy), disconnectSources (copy)
		Flag2 = true
		runCleanup()
		disconnectSources()
	end
	
	local function scope(Key)
		-- upvalues: Tbl (copy), Observer (ref)
		Tbl[Key] = true
		
		return Observer
	end
	
	local function runEffect()
		-- upvalues: v2 (ref), p6 (copy), HasNextEntry (upval), BeginEffectRun (upval), evaluateWithScope (upval), p5 (copy), scope (copy), EndEffectRun (upval), SignalsEffectCleanup (upval), Flag2 (ref), runCleanup (copy)
		runCleanup()
		local EvaluateWithScopeResult = nil
		if HasNextEntry then
			local BeginEffectRunResult = BeginEffectRun()
			local Success, Result = xpcall(function()
				-- upvalues: evaluateWithScope (upval), p5 (upval), scope (upval)
				return evaluateWithScope(p5, scope)
			end, debug.traceback)
			EndEffectRun(BeginEffectRunResult, p6)
			
			if not Success then
				error(Result, 0)
			end
			EvaluateWithScopeResult = Result
		else
			EvaluateWithScopeResult = evaluateWithScope(p5, scope)
		end
		if SignalsEffectCleanup and typeof(EvaluateWithScopeResult) == "function" then
			v2 = EvaluateWithScopeResult
			
			if Flag2 and v2 then
				local v4 = v2
				v2 = nil
				local Success1, Result1 = xpcall(v4, debug.traceback)
				
				if not Success1 then
					warn(`Signals: effect cleanup errored{if p6 then ` in '{p49}'` else ""}: {Result1}`)
				end
			end
		end
	end
	
	local Callback1 = nil
	
	local function enqueueExternal() --[[ Line: 919 | Recovered 2 calls inlined by the compiler ]]
		-- upvalues: Callback (copy), Callback1 (ref), Flag1 (ref)
		local Flag = false
		local Success, Result = xpcall(function()
			-- upvalues: Callback (upval), Flag (ref), Callback1 (upval)
			Callback(function()
				-- upvalues: Flag (upval), Callback1 (upval)
				assert(Flag, "Signals: scheduleWork must defer effect work")
				Callback1()
			end)
		end, debug.traceback)
		Flag = true
		
		if not Success then
			Flag1 = false
			error(Result, 0)
		end
	end
	
	Callback1 = function()
		-- upvalues: Flag2 (ref), Flag1 (ref), Flag (ref), runEffect (copy), ClockTime (ref), Tbl (copy), Observer (ref), disconnectSources (copy)
		if Flag2 then return end
		Flag1 = false
		
		if not Flag then
			runEffect()
			ClockTime = os.clock()
			Flag = true
			
			return
		end
		for i in Tbl do
			local v5 = i()
			
			if ClockTime < v5 then
				disconnectSources()
				runEffect()
				ClockTime = os.clock()
				
				return
			end
		end
		for i1 in Tbl do
			i1(Observer)
		end
	end
	
	Observer = function()
		-- upvalues: Flag2 (ref), Flag1 (ref), Callback (copy), Callback1 (ref), ScheduleFunction (upval), enqueueExternal (copy)
		if not Flag2 and not Flag1 then
			Flag1 = true
			
			if Callback then
				enqueueExternal()
			else
				ScheduleFunction(Callback1)
			end
		end
	end
	
	if Callback then
		Flag1 = true
		enqueueExternal()
	else
		runEffect()
		ClockTime = os.clock()
		Flag = true
	end
	return dispose
end

local function runCompactCleanup(Entry) --[[ Line: 1004 | Recovered 3 calls inlined by the compiler ]]
	local Entry1 = Entry[5]
	
	if Entry1 then
		Entry[5] = nil
		local Success, Result = xpcall(Entry1, debug.traceback)
		
		if not Success then
			local Entry2 = Entry[10]
			warn(`Signals: effect cleanup errored{if Entry2 then ` in '{Entry2}'` else ""}: {Result}`)
		end
	end
end

local function runCompactEffect(Entry)
	-- upvalues: HasNextEntry (ref), BeginEffectRun (ref), evaluateWithScope (copy), EndEffectRun (ref), SignalsEffectCleanup (copy), runCompactCleanup (copy), addSourceToSlot (copy)
	runCompactCleanup(Entry)
	local Entry1: (any) -> any = Entry[7]
	
	if Entry1 == nil then
		local Entry2 = Entry[6]
		
		Entry1 = function(Key)
			-- upvalues: Entry (copy), Entry2 (copy), addSourceToSlot (upval)
			addSourceToSlot(Entry, 4, Key)
			return Entry2
		end
		
		Entry[7] = Entry1
	end
	local Entry3 = Entry[3]
	local EvaluateWithScopeResult = nil
	
	if HasNextEntry then
		local BeginEffectRunResult = BeginEffectRun()
		local Success, Result = xpcall(function()
			-- upvalues: evaluateWithScope (upval), Entry3 (copy), Entry1 (ref)
			return evaluateWithScope(Entry3, Entry1)
		end, debug.traceback)
		EndEffectRun(BeginEffectRunResult, Entry[10])
		
		if not Success then
			error(Result, 0)
		end
		EvaluateWithScopeResult = Result
	else
		EvaluateWithScopeResult = evaluateWithScope(Entry3, Entry1)
	end
	if SignalsEffectCleanup and typeof(EvaluateWithScopeResult) == "function" then
		Entry[5] = EvaluateWithScopeResult
		
		if bit32.btest(Entry[2], 2) then
			runCompactCleanup(Entry)
		end
	end
end

local function processCompactEffect(Entry)
	-- upvalues: runCompactEffect (copy), disconnectSourceSlot (copy)
	if bit32.btest(Entry[2], 2) then return end
	Entry[2] = bit32.band(Entry[2], 4294967294)
	local Entry1: number = Entry[1]
	
	if Entry1 < 0 then
		runCompactEffect(Entry)
		Entry[1] = os.clock()
		
		return
	end
	local Callback = Entry[4]
	local Flag = false
	
	if type(Callback) == "function" then
		Flag = Entry1 < Callback()
	elseif Callback ~= nil then
		for i in Callback do
			if Entry1 < i() then
				Flag = true
				break
			end
		end
	end
	if Flag then
		disconnectSourceSlot(Entry, 4, Entry[6])
		runCompactEffect(Entry)
		Entry[1] = os.clock()
		
		return
	end
	local Entry2 = Entry[6]
	
	if type(Callback) == "function" then
		Callback(Entry2)
		
		return
	end
	if Callback ~= nil then
		for i1 in Callback do
			i1(Entry2)
		end
	end
end

local function enqueueCompactExternal(Entry)
	-- upvalues: processCompactEffect (copy)
	local Flag = false
	local Callback = Entry[9]
	local Success, Result = xpcall(function()
		-- upvalues: Callback (copy), Flag (ref), processCompactEffect (upval), Entry (copy)
		Callback(function()
			-- upvalues: Flag (upval), processCompactEffect (upval), Entry (upval)
			assert(Flag, "Signals: scheduleWork must defer effect work")
			processCompactEffect(Entry)
		end)
	end, debug.traceback)
	Flag = true
	
	if not Success then
		Entry[2] = bit32.band(Entry[2], 4294967294)
		error(Result, 0)
	end
end

local function notifyCompactEffect(Entry)
	-- upvalues: enqueueCompactExternal (copy), processCompactEffect (copy), ScheduleFunction (copy)
	if Entry[2] == 0 then
		Entry[2] = 1
		
		if Entry[9] then
			enqueueCompactExternal(Entry)
			
			return
		end
		local Entry1: () -> () = Entry[8]
		
		if Entry1 == nil then
			Entry1 = function()
				-- upvalues: processCompactEffect (upval), Entry (copy)
				processCompactEffect(Entry)
			end
			
			Entry[8] = Entry1
		end
		ScheduleFunction(Entry1)
	end
end

local function createCompactEffect(p7, p8, p9)
	-- upvalues: notifyCompactEffect (copy), disconnectSourceSlot (copy), enqueueCompactExternal (copy), runCompactEffect (copy), runCompactCleanup (copy)
	local List = nil
	List = if p8 == nil and p9 == nil then {
		-1, 0, p7, nil, nil, nil, nil, nil
	} else {
		-1, 0, p7, nil, nil, nil, nil, nil, p8, p9
	}
	
	local function obs()
		-- upvalues: notifyCompactEffect (upval), List (ref)
		notifyCompactEffect(List)
	end
	
	List[6] = obs
	
	local function dispose()
		-- upvalues: List (ref), disconnectSourceSlot (upval), obs (copy), runCompactCleanup (upval)
		List[2] = bit32.bor(List[2], 2)
		local List1 = List
		runCompactCleanup(List1)
		disconnectSourceSlot(List, 4, obs)
	end
	
	if p8 then
		List[2] = 1
		enqueueCompactExternal(List)
	else
		runCompactEffect(List)
		List[1] = os.clock()
	end
	return dispose
end

return {
	createSignal = if SignalsCompactSignal then createCompactSignal else createSignal,
	createComputed = if SignalsCompactComputed then createCompactComputed else createComputed,
	createEffect = if SignalsCompactEffect then createCompactEffect else createEffect,
	configure = function(p7)
		-- upvalues: ShowInternals (ref), WarnScopelessReads (ref), Report (ref)
		if p7.showInternals ~= nil then
			ShowInternals = p7.showInternals
		end
		if p7.warnScopelessReads ~= nil then
			WarnScopelessReads = p7.warnScopelessReads
		end
		if p7.report ~= nil then
			Report = p7.report
		end
	end,
	getDebugState = function(p7)
		-- upvalues: Meta (copy)
		return Meta[p7]
	end,
	setHooks = function(p7)
		-- upvalues: HasNextEntry (ref), OnSignalSet (ref), noop (copy), OnSignalNotify (ref), BeginComputedEval (ref), noopReturningZero (copy), EndComputedEval (ref), BeginEffectRun (ref), EndEffectRun (ref)
		local T = if p7 == nil then {} else p7
		HasNextEntry = next(T) ~= nil
		OnSignalSet = T.onSignalSet or noop
		OnSignalNotify = T.onSignalNotify or noop
		BeginComputedEval = T.beginComputedEval or noopReturningZero
		EndComputedEval = T.endComputedEval or noop
		BeginEffectRun = T.beginEffectRun or noopReturningZero
		EndEffectRun = T.endEffectRun or noop
	end,
	isCallable = function(Callback): boolean
		if type(Callback) == "function" then
			return true
		elseif type(Callback) == "table" then
			local Meta = getmetatable(Callback)
			
			return type(Meta) == "table" and typeof(Meta.__call) == "function"
		else
			return false
		end
	end
}