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
local self = setmetatable({}, { __mode = "k" })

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

local function _(p1)
	-- upvalues: Frozen (copy)
	return (setmetatable(p1, Frozen))
end

local function defaultEquals(p1, p2): boolean
	return p1 == p2
end

local t = {}

local _ = function()
	-- upvalues: t (copy), Report (ref)
	local DebugInfo, DebugInfo2 = debug.info(4, "sl")
	local Text: string = `{tostring(DebugInfo)}:{tostring(DebugInfo2)}`
	
	if t[Text] == nil then
		t[Text] = true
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

local SIGNALSVALIDATIONENABLED = _G.__SIGNALS_VALIDATION_ENABLED__ or _G.__DEV__
local Callback = if SIGNALSVALIDATIONENABLED then callUserSpaceWithScopeValidation else CallUserSpaceModule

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
	-- upvalues: defaultEquals (copy), ShowInternals (ref), CallUserSpaceModule (copy), Frozen (copy), WarnScopelessReads (ref), Count (ref), t (copy), Report (ref), HasNextEntry (ref), OnSignalNotify (ref), OnSignalSet (ref), FlushFunction (copy), self (copy)
	local Flag = false
	local ClockTime = 0
	local Value1 = nil
	local self1 = nil
	local DefaultEquals = if p1 == nil then defaultEquals else p1
	local Config = if ShowInternals then { version = 0, name = Name, value = Value } else nil
	
	local function ensureInitialized()
		-- upvalues: Flag (ref), Value1 (ref), Value (copy), CallUserSpaceModule (upval), ClockTime (ref), self1 (ref), Frozen (upval), Config (copy)
		if not Flag then
			Flag = true
			Value1 = if typeof(Value) == "function" then CallUserSpaceModule(Value) else Value
			ClockTime = os.clock()
			self1 = setmetatable({}, Frozen)
			
			if Config then
				Config.version = ClockTime
				Config.value = Value1
				Config.observers = self1
			end
		end
	end
	
	local function source(Key, p3)
		-- upvalues: self1 (ref), ClockTime (ref)
		if Key == nil then
			return ClockTime
		end
		if p3 then
			self1[Key] = nil
		else
			self1[Key] = true
		end
		return 0
	end
	
	local function _(Callback)
		-- upvalues: source (copy), self1 (ref), WarnScopelessReads (upval), Count (upval), t (upval), Report (upval)
		if Callback then
			local CallbackResult = Callback(source)
			
			if CallbackResult ~= nil then
				self1[CallbackResult] = true
				
				return
			end
		elseif Callback == nil and WarnScopelessReads and Count > 0 then
			local DebugInfo, DebugInfo2 = debug.info(4, "sl")
			local Text: string = `{tostring(DebugInfo)}:{tostring(DebugInfo2)}`
			
			if t[Text] == nil then
				t[Text] = true
				Report(`Signals: a source was read without naming a scope at {Text}, so nothing re-runs when it changes`)
			end
		end
	end
	
	local function notifyObservers()
		-- upvalues: HasNextEntry (upval), self1 (ref), OnSignalNotify (upval)
		if HasNextEntry then
			local Count = 0
			
			for i in self1 do
				i()
				Count += 1
			end
			OnSignalNotify(Count)
		else
			for i1 in self1 do
				i1()
			end
		end
		table.clear(self1)
	end
	
	local function getter(Callback)
		-- upvalues: ensureInitialized (copy), source (copy), self1 (ref), WarnScopelessReads (upval), Count (upval), t (upval), Report (upval), Value1 (ref)
		ensureInitialized()
		
		if Callback then
			local CallbackResult = Callback(source)
			
			if CallbackResult ~= nil then
				self1[CallbackResult] = true
			end
		elseif Callback == nil and WarnScopelessReads and Count > 0 then
			local DebugInfo, DebugInfo2 = debug.info(4, "sl")
			local Text: string = `{tostring(DebugInfo)}:{tostring(DebugInfo2)}`
			
			if t[Text] == nil then
				t[Text] = true
				Report(`Signals: a source was read without naming a scope at {Text}, so nothing re-runs when it changes`)
			end
		end
		return Value1
	end
	
	local function setter(p3)
		-- upvalues: ensureInitialized (copy), CallUserSpaceModule (upval), Value1 (ref), DefaultEquals (copy), HasNextEntry (upval), OnSignalSet (upval), ClockTime (ref), Config (copy), notifyObservers (copy), p2 (copy), FlushFunction (upval)
		ensureInitialized()
		local CallUserSpaceModuleResult = if typeof(p3) == "function" then CallUserSpaceModule(p3, Value1) else p3
		
		if not CallUserSpaceModule(DefaultEquals, Value1, CallUserSpaceModuleResult) then
			if HasNextEntry then
				OnSignalSet()
			end
			Value1 = CallUserSpaceModuleResult
			ClockTime = os.clock()
			
			if Config then
				Config.version = ClockTime
				Config.value = Value1
			end
			notifyObservers()
			
			if p2 == nil or p2.flushOnSet ~= false then
				FlushFunction()
			end
		end
	end
	
	if Config then
		self[getter] = Config
	end
	return getter, setter
end

local function ensureCompactInitialized(Entry)
	-- upvalues: CallUserSpaceModule (copy), Frozen (copy)
	if not Entry[1] then
		Entry[1] = true
		local Entry1 = Entry[5]
		Entry[2] = if typeof(Entry1) == "function" then CallUserSpaceModule(Entry1) else Entry1
		Entry[5] = nil
		Entry[3] = os.clock()
		local Entry2 = Entry[9]
		
		if Entry2 then
			Entry[4] = setmetatable({}, Frozen)
			Entry2.version = Entry[3]
			Entry2.value = Entry[2]
			Entry2.observers = Entry[4]
		end
	end
end

local _ = function(Entry)
	-- upvalues: Frozen (copy)
	local Entry1 = Entry[4]
	
	if Entry1 == nil then
		Entry1 = setmetatable({}, Frozen)
		Entry[4] = Entry1
	end
	return Entry1
end

local _ = function(Entry)
	-- upvalues: Frozen (copy)
	local Entry1 = Entry[7]
	
	if Entry1 then
		return Entry1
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
					v2 = setmetatable({}, Frozen)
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

local _ = function(Entry, Callback)
	-- upvalues: Frozen (copy), WarnScopelessReads (ref), Count (ref), t (copy), Report (ref)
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
						v2 = setmetatable({}, Frozen)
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
				Entry3 = setmetatable({}, Frozen)
				Entry[4] = Entry3
			end
			Entry3[CallbackResult] = true
			
			return
		end
	elseif Callback == nil and WarnScopelessReads and Count > 0 then
		local DebugInfo, DebugInfo2 = debug.info(4, "sl")
		local Text: string = `{tostring(DebugInfo)}:{tostring(DebugInfo2)}`
		
		if t[Text] == nil then
			t[Text] = true
			Report(`Signals: a source was read without naming a scope at {Text}, so nothing re-runs when it changes`)
		end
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
	-- upvalues: ShowInternals (ref), defaultEquals (copy), ensureCompactInitialized (copy), Frozen (copy), WarnScopelessReads (ref), Count (ref), t (copy), Report (ref), CallUserSpaceModule (copy), HasNextEntry (ref), OnSignalSet (ref), notifyCompactObservers (copy), FlushFunction (copy), self (copy)
	local Config = if ShowInternals then { version = 0, name = Name, value = Value } else nil
	local ClockTimes = {
		false, nil, 0, nil, Value, if p3 == nil then defaultEquals else p3, nil, p4,
		Config
	}
	
	local function getter(Callback)
		-- upvalues: ensureCompactInitialized (upval), ClockTimes (copy), Frozen (upval), WarnScopelessReads (upval), Count (upval), t (upval), Report (upval)
		ensureCompactInitialized(ClockTimes)
		
		if Callback then
			local ClockTime = ClockTimes[7]
			local ClockTime1 = nil
			
			if ClockTime then
				ClockTime1 = ClockTime
			else
				local function source(Key, p5)
					-- upvalues: ClockTimes (copy), Frozen (upval)
					if Key == nil then
						return ClockTimes[3]
					end
					if p5 then
						local v1 = ClockTimes[4]
						
						if v1 then
							v1[Key] = nil
						end
					else
						local v2 = ClockTimes[4]
						
						if v2 == nil then
							v2 = setmetatable({}, Frozen)
							ClockTimes[4] = v2
						end
						v2[Key] = true
					end
					return 0
				end
				
				ClockTimes[7] = source
				ClockTime1 = source
			end
			local CallbackResult = Callback(ClockTime1)
			
			if CallbackResult ~= nil then
				local ClockTime2 = ClockTimes[4]
				
				if ClockTime2 == nil then
					ClockTime2 = setmetatable({}, Frozen)
					ClockTimes[4] = ClockTime2
				end
				ClockTime2[CallbackResult] = true
			end
		elseif Callback == nil and WarnScopelessReads and Count > 0 then
			local DebugInfo, DebugInfo2 = debug.info(4, "sl")
			local Text: string = `{tostring(DebugInfo)}:{tostring(DebugInfo2)}`
			
			if t[Text] == nil then
				t[Text] = true
				Report(`Signals: a source was read without naming a scope at {Text}, so nothing re-runs when it changes`)
			end
		end
		return ClockTimes[2]
	end
	
	local function setter(p5)
		-- upvalues: ensureCompactInitialized (upval), ClockTimes (copy), CallUserSpaceModule (upval), HasNextEntry (upval), OnSignalSet (upval), Config (copy), notifyCompactObservers (upval), FlushFunction (upval)
		ensureCompactInitialized(ClockTimes)
		local ClockTime = ClockTimes[2]
		local CallUserSpaceModuleResult = if typeof(p5) == "function" then CallUserSpaceModule(p5, ClockTime) else p5
		
		if not CallUserSpaceModule(ClockTimes[6], ClockTime, CallUserSpaceModuleResult) then
			if HasNextEntry then
				OnSignalSet()
			end
			ClockTimes[2] = CallUserSpaceModuleResult
			ClockTimes[3] = os.clock()
			
			if Config then
				Config.version = ClockTimes[3]
				Config.value = CallUserSpaceModuleResult
			end
			notifyCompactObservers(ClockTimes)
			local ClockTime1 = ClockTimes[8]
			
			if ClockTime1 == nil or ClockTime1.flushOnSet ~= false then
				FlushFunction()
			end
		end
	end
	
	if Config then
		self[getter] = Config
	end
	return getter, setter
end

local function createComputed(p3, p4, Name)
	-- upvalues: defaultEquals (copy), ShowInternals (ref), HasNextEntry (ref), evaluateWithScope (copy), BeginComputedEval (ref), EndComputedEval (ref), Frozen (copy), CallUserSpaceModule (copy), WarnScopelessReads (ref), Count (ref), t (copy), Report (ref), self (copy)
	local Flag = false
	local Flag1 = false
	local v1 = 0
	local ClockTime = 0
	local Value = nil
	local T = nil
	local self1 = nil
	local DefaultEquals = if p4 == nil then defaultEquals else p4
	local Config = if ShowInternals then { version = 0, name = Name } else nil
	
	local function _()
		-- upvalues: self1 (ref)
		for i in self1 do
			i()
		end
		table.clear(self1)
	end
	
	local function observer()
		-- upvalues: Flag1 (ref), self1 (ref)
		if not Flag1 then
			Flag1 = true
			
			for i in self1 do
				i()
			end
			table.clear(self1)
		end
	end
	
	local function scope(Key)
		-- upvalues: T (ref), observer (copy)
		T[Key] = true
		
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
		-- upvalues: Flag (ref), self1 (ref), Frozen (upval), T (ref), Value (ref), evaluate (copy), ClockTime (ref), v1 (ref), Config (copy)
		if not Flag then
			Flag = true
			self1 = setmetatable({}, Frozen)
			T = {}
			Value = evaluate()
			ClockTime = os.clock()
			v1 = ClockTime
			
			if Config then
				Config.version = ClockTime
				Config.value = Value
			end
		end
	end
	
	local _ = function()
		-- upvalues: T (ref), observer (copy)
		for i in T do
			i(observer, true)
		end
		table.clear(T)
	end
	
	local function flushNotifications()
		-- upvalues: Flag1 (ref), T (ref), ClockTime (ref), observer (copy), evaluate (copy), CallUserSpaceModule (upval), DefaultEquals (copy), Value (ref), v1 (ref), Config (copy)
		if Flag1 then
			Flag1 = false
			
			for i in T do
				if ClockTime < i() then
					for i1 in T do
						i1(observer, true)
					end
					table.clear(T)
					local EvaluateResult = evaluate()
					ClockTime = os.clock()
					
					if not CallUserSpaceModule(DefaultEquals, Value, EvaluateResult) then
						Value = EvaluateResult
						v1 = ClockTime
						
						if Config then
							Config.version = ClockTime
							Config.value = Value
						end
					end
					return
				end
			end
			for i2 in T do
				i2(observer)
			end
		end
	end
	
	local function source(Key, p5)
		-- upvalues: self1 (ref), flushNotifications (copy), v1 (ref)
		if Key == nil then
			flushNotifications()
			
			return v1
		end
		if p5 then
			self1[Key] = nil
		else
			self1[Key] = true
		end
		return 0
	end
	
	local _ = function(Callback)
		-- upvalues: source (copy), self1 (ref), WarnScopelessReads (upval), Count (upval), t (upval), Report (upval)
		if Callback then
			local CallbackResult = Callback(source)
			
			if CallbackResult ~= nil then
				self1[CallbackResult] = true
				
				return
			end
		elseif Callback == nil and WarnScopelessReads and Count > 0 then
			local DebugInfo, DebugInfo2 = debug.info(4, "sl")
			local Text: string = `{tostring(DebugInfo)}:{tostring(DebugInfo2)}`
			
			if t[Text] == nil then
				t[Text] = true
				Report(`Signals: a source was read without naming a scope at {Text}, so nothing re-runs when it changes`)
			end
		end
	end
	
	local function getter(Callback)
		-- upvalues: ensureInitialized (copy), flushNotifications (copy), source (copy), self1 (ref), WarnScopelessReads (upval), Count (upval), t (upval), Report (upval), Value (ref)
		ensureInitialized()
		flushNotifications()
		
		if Callback then
			local CallbackResult = Callback(source)
			
			if CallbackResult ~= nil then
				self1[CallbackResult] = true
			end
		elseif Callback == nil and WarnScopelessReads and Count > 0 then
			local DebugInfo, DebugInfo2 = debug.info(4, "sl")
			local Text: string = `{tostring(DebugInfo)}:{tostring(DebugInfo2)}`
			
			if t[Text] == nil then
				t[Text] = true
				Report(`Signals: a source was read without naming a scope at {Text}, so nothing re-runs when it changes`)
			end
		end
		return Value
	end
	
	if Config then
		self[getter] = Config
	end
	return getter
end

local _ = function(Keys, Key, Key1)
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

local function disconnectSourceSlot(ClockTimes, Key, Obs)
	local Callback: (any, any) -> () = ClockTimes[Key]
	
	if Callback ~= nil then
		if type(Callback) == "function" then
			Callback(Obs, true)
			ClockTimes[Key] = nil
			
			return
		end
		for i in Callback do
			i(Obs, true)
		end
		table.clear(Callback)
	end
end

local _ = function(Entry)
	local Entry1 = Entry[7]
	
	if Entry1 then
		for i in Entry1 do
			i()
		end
		table.clear(Entry1)
	end
end

local _ = function(Entry)
	if not Entry[4] then
		Entry[4] = true
		local Entry1 = Entry[7]
		
		if Entry1 then
			for i in Entry1 do
				i()
			end
			table.clear(Entry1)
		end
	end
end

local function evaluateCompactComputed(Entry)
	-- upvalues: HasNextEntry (ref), evaluateWithScope (copy), BeginComputedEval (ref), EndComputedEval (ref)
	local Entry1: (any) -> any = Entry[9]
	
	if Entry1 == nil then
		local function v154()
			-- upvalues: Entry (copy)
			if not Entry[4] then
				Entry[4] = true
				local Entry1 = Entry[7]
				
				if Entry1 then
					for i in Entry1 do
						i()
					end
					table.clear(Entry1)
				end
			end
		end
		
		Entry1 = function(Key)
			-- upvalues: Entry (copy), v154 (copy)
			local Entry1 = Entry[6]
			
			if Entry1 == nil then
				Entry[6] = Key
			elseif Entry1 ~= Key then
				if type(Entry1) == "function" then
					Entry[6] = { [Entry1] = true, [Key] = true }
				else
					Entry1[Key] = true
				end
			end
			return v154
		end
		
		Entry[8] = v154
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

local _ = function(Entry)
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
		return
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

local _ = function(Entry)
	-- upvalues: Frozen (copy)
	local Entry1 = Entry[7]
	
	if Entry1 == nil then
		Entry1 = setmetatable({}, Frozen)
		Entry[7] = Entry1
	end
	return Entry1
end

local _ = function(Entry)
	-- upvalues: Frozen (copy), flushCompactComputed (copy)
	local Entry1 = Entry[10]
	
	if Entry1 then
		return Entry1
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
					v3 = setmetatable({}, Frozen)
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

local _ = function(Entry, Callback)
	-- upvalues: Frozen (copy), flushCompactComputed (copy), WarnScopelessReads (ref), Count (ref), t (copy), Report (ref)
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
						v3 = setmetatable({}, Frozen)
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
				Entry3 = setmetatable({}, Frozen)
				Entry[7] = Entry3
			end
			Entry3[CallbackResult] = true
			
			return
		end
	elseif Callback == nil and WarnScopelessReads and Count > 0 then
		local DebugInfo, DebugInfo2 = debug.info(4, "sl")
		local Text: string = `{tostring(DebugInfo)}:{tostring(DebugInfo2)}`
		
		if t[Text] == nil then
			t[Text] = true
			Report(`Signals: a source was read without naming a scope at {Text}, so nothing re-runs when it changes`)
		end
	end
end

local function createCompactComputed(p5, p6, Name)
	-- upvalues: ShowInternals (ref), evaluateCompactComputed (copy), flushCompactComputed (copy), Frozen (copy), WarnScopelessReads (ref), Count (ref), t (copy), Report (ref), self (copy)
	local Config = if ShowInternals then { version = 0, name = Name } else nil
	local List = nil
	List = if p6 == nil and Config == nil then {
		-1, nil, 0, false, p5, nil, nil, nil, nil, nil
	} else {
		-1, nil, 0, false, p5, nil, nil, nil, nil, nil, p6, Config
	}
	
	local function getter(Callback)
		-- upvalues: List (ref), evaluateCompactComputed (upval), flushCompactComputed (upval), Frozen (upval), WarnScopelessReads (upval), Count (upval), t (upval), Report (upval)
		if List[1] < 0 then
			local ClockTimes = List
			
			if ClockTimes[1] < 0 then
				ClockTimes[1] = 0
				local EvaluateCompactComputedResult = evaluateCompactComputed(ClockTimes)
				local ClockTime = os.clock()
				ClockTimes[2] = EvaluateCompactComputedResult
				ClockTimes[1] = ClockTime
				ClockTimes[3] = ClockTime
				local ClockTime1 = ClockTimes[12]
				
				if ClockTime1 then
					ClockTime1.version = ClockTime
					ClockTime1.value = EvaluateCompactComputedResult
				end
			end
		elseif List[4] then
			flushCompactComputed(List)
		end
		if Callback then
			local Entry = List[10]
			
			if not Entry then
				local Sources = List
				local Source = Sources[10]
				
				if Source then
					Entry = Source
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
								v3 = setmetatable({}, Frozen)
								Sources[7] = v3
							end
							v3[Key] = true
						end
						return 0
					end
					
					Sources[10] = source
					Entry = source
				end
			end
			local CallbackResult = Callback(Entry)
			
			if CallbackResult ~= nil then
				local Entry1 = List[7]
				
				if not Entry1 then
					local List1 = List
					Entry1 = List1[7]
					
					if Entry1 == nil then
						Entry1 = setmetatable({}, Frozen)
						List1[7] = Entry1
					end
				end
				Entry1[CallbackResult] = true
			end
		elseif Callback == nil and WarnScopelessReads and Count > 0 and WarnScopelessReads and Count > 0 then
			local DebugInfo, DebugInfo2 = debug.info(4, "sl")
			local Text: string = `{tostring(DebugInfo)}:{tostring(DebugInfo2)}`
			
			if t[Text] == nil then
				t[Text] = true
				Report(`Signals: a source was read without naming a scope at {Text}, so nothing re-runs when it changes`)
			end
		end
		return List[2]
	end
	
	if Config then
		self[getter] = Config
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
	
	local function _()
		-- upvalues: v2 (ref), p6 (copy)
		if v2 then
			local v3 = v2
			v2 = nil
			local Success, Result = xpcall(v3, debug.traceback)
			
			if not Success then
				warn(`Signals: effect cleanup errored{if p6 then ` in '{p46}'` else ""}: {Result}`)
			end
		end
	end
	
	local _ = function()
		-- upvalues: Tbl (copy), Observer (ref)
		for i in Tbl do
			i(Observer, true)
		end
		table.clear(Tbl)
	end
	
	local function dispose()
		-- upvalues: Flag2 (ref), v2 (ref), p6 (copy), Tbl (copy), Observer (ref)
		Flag2 = true
		
		if v2 then
			local v4 = v2
			v2 = nil
			local Success, Result = xpcall(v4, debug.traceback)
			
			if not Success then
				warn(`Signals: effect cleanup errored{if p6 then ` in '{p46}'` else ""}: {Result}`)
			end
		end
		for i in Tbl do
			i(Observer, true)
		end
		table.clear(Tbl)
	end
	
	local function scope(Key)
		-- upvalues: Tbl (copy), Observer (ref)
		Tbl[Key] = true
		
		return Observer
	end
	
	local function runEffect()
		-- upvalues: v2 (ref), p6 (copy), HasNextEntry (upval), BeginEffectRun (upval), evaluateWithScope (upval), p5 (copy), scope (copy), EndEffectRun (upval), SignalsEffectCleanup (upval), Flag2 (ref)
		if v2 then
			local v5 = v2
			v2 = nil
			local Success, Result = xpcall(v5, debug.traceback)
			
			if not Success then
				warn(`Signals: effect cleanup errored{if p6 then ` in '{p46}'` else ""}: {Result}`)
			end
		end
		local EvaluateWithScopeResult = nil
		if HasNextEntry then
			local BeginEffectRunResult = BeginEffectRun()
			local Success1, Result1 = xpcall(function()
				-- upvalues: evaluateWithScope (upval), p5 (upval), scope (upval)
				return evaluateWithScope(p5, scope)
			end, debug.traceback)
			EndEffectRun(BeginEffectRunResult, p6)
			
			if not Success1 then
				error(Result1, 0)
			end
			EvaluateWithScopeResult = Result1
		else
			EvaluateWithScopeResult = evaluateWithScope(p5, scope)
		end
		if SignalsEffectCleanup and typeof(EvaluateWithScopeResult) == "function" then
			v2 = EvaluateWithScopeResult
			
			if Flag2 and v2 then
				local v6 = v2
				v2 = nil
				local Success2, Result2 = xpcall(v6, debug.traceback)
				
				if not Success2 then
					warn(`Signals: effect cleanup errored{if p6 then ` in '{p46}'` else ""}: {Result2}`)
				end
			end
		end
	end
	
	local ProcessNotification = nil
	
	local _ = function()
		-- upvalues: Callback (copy), ProcessNotification (ref), Flag1 (ref)
		local Flag = false
		local Success, Result = xpcall(function()
			-- upvalues: Callback (upval), Flag (ref), ProcessNotification (upval)
			Callback(function()
				-- upvalues: Flag (upval), ProcessNotification (upval)
				assert(Flag, "Signals: scheduleWork must defer effect work")
				ProcessNotification()
			end)
		end, debug.traceback)
		Flag = true
		
		if not Success then
			Flag1 = false
			error(Result, 0)
		end
	end
	
	ProcessNotification = function()
		-- upvalues: Flag2 (ref), Flag1 (ref), Flag (ref), runEffect (copy), ClockTime (ref), Tbl (copy), Observer (ref)
		if Flag2 then return end
		Flag1 = false
		
		if not Flag then
			runEffect()
			ClockTime = os.clock()
			Flag = true
			
			return
		end
		for i in Tbl do
			if ClockTime < i() then
				for i1 in Tbl do
					i1(Observer, true)
				end
				table.clear(Tbl)
				runEffect()
				ClockTime = os.clock()
				
				return
			end
		end
		for i2 in Tbl do
			i2(Observer)
		end
	end
	
	Observer = function()
		-- upvalues: Flag2 (ref), Flag1 (ref), Callback (copy), ProcessNotification (ref), ScheduleFunction (upval)
		if not Flag2 and not Flag1 then
			Flag1 = true
			
			if Callback then
				local Flag = false
				local Success, Result = xpcall(function()
					-- upvalues: Callback (upval), Flag (ref), ProcessNotification (upval)
					Callback(function()
						-- upvalues: Flag (upval), ProcessNotification (upval)
						assert(Flag, "Signals: scheduleWork must defer effect work")
						ProcessNotification()
					end)
				end, debug.traceback)
				Flag = true
				
				if not Success then
					Flag1 = false
					error(Result, 0)
				end
				return
			else
				local Flag: (any) -> () = ScheduleFunction
				Flag(ProcessNotification)
			end
		end
	end
	
	if Callback then
		Flag1 = true
		local Flag3 = false
		local Success, Result = xpcall(function()
			-- upvalues: Callback (copy), Flag3 (ref), ProcessNotification (ref)
			Callback(function()
				-- upvalues: Flag3 (upval), ProcessNotification (upval)
				assert(Flag3, "Signals: scheduleWork must defer effect work")
				ProcessNotification()
			end)
		end, debug.traceback)
		Flag3 = true
		
		if not Success then
			Flag1 = false
			error(Result, 0)
		end
	else
		runEffect()
		ClockTime = os.clock()
		Flag = true
	end
	return dispose
end

local _ = function(Entry)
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
	-- upvalues: HasNextEntry (ref), BeginEffectRun (ref), evaluateWithScope (copy), EndEffectRun (ref), SignalsEffectCleanup (copy)
	local Entry1 = Entry[5]
	
	if Entry1 then
		Entry[5] = nil
		local Success, Result = xpcall(Entry1, debug.traceback)
		
		if not Success then
			local Entry3 = Entry[10]
			warn(`Signals: effect cleanup errored{if Entry3 then ` in '{Entry3}'` else ""}: {Result}`)
		end
	end
	local Entry2: (any) -> any = Entry[7]
	
	if Entry2 == nil then
		local Entry4 = Entry[6]
		
		Entry2 = function(Key)
			-- upvalues: Entry (copy), Entry4 (copy)
			local Entry1 = Entry[4]
			
			if Entry1 == nil then
				Entry[4] = Key
			elseif Entry1 ~= Key then
				if type(Entry1) == "function" then
					Entry[4] = { [Entry1] = true, [Key] = true }
				else
					Entry1[Key] = true
				end
			end
			return Entry4
		end
		
		Entry[7] = Entry2
	end
	local Entry5 = Entry[3]
	local EvaluateWithScopeResult = nil
	
	if HasNextEntry then
		local BeginEffectRunResult = BeginEffectRun()
		local Success1, Result1 = xpcall(function()
			-- upvalues: evaluateWithScope (upval), Entry5 (copy), Entry2 (ref)
			return evaluateWithScope(Entry5, Entry2)
		end, debug.traceback)
		EndEffectRun(BeginEffectRunResult, Entry[10])
		
		if not Success1 then
			error(Result1, 0)
		end
		EvaluateWithScopeResult = Result1
	else
		EvaluateWithScopeResult = evaluateWithScope(Entry5, Entry2)
	end
	if SignalsEffectCleanup and typeof(EvaluateWithScopeResult) == "function" then
		Entry[5] = EvaluateWithScopeResult
		
		if bit32.btest(Entry[2], 2) then
			local Entry6 = Entry[5]
			
			if Entry6 then
				Entry[5] = nil
				local Success2, Result2 = xpcall(Entry6, debug.traceback)
				
				if not Success2 then
					local Entry7 = Entry[10]
					warn(`Signals: effect cleanup errored{if Entry7 then ` in '{Entry7}'` else ""}: {Result2}`)
				end
			end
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
	-- upvalues: notifyCompactEffect (copy), disconnectSourceSlot (copy), enqueueCompactExternal (copy), runCompactEffect (copy)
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
		-- upvalues: List (ref), disconnectSourceSlot (upval), obs (copy)
		List[2] = bit32.bor(List[2], 2)
		local List1 = List
		local Entry = List1[5]
		
		if Entry then
			List1[5] = nil
			local Success, Result = xpcall(Entry, debug.traceback)
			
			if not Success then
				local Entry1 = List1[10]
				warn(`Signals: effect cleanup errored{if Entry1 then ` in '{Entry1}'` else ""}: {Result}`)
			end
		end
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
	configure = function(p10)
		-- upvalues: ShowInternals (ref), WarnScopelessReads (ref), Report (ref)
		if p10.showInternals ~= nil then
			ShowInternals = p10.showInternals
		end
		if p10.warnScopelessReads ~= nil then
			WarnScopelessReads = p10.warnScopelessReads
		end
		if p10.report ~= nil then
			Report = p10.report
		end
	end,
	getDebugState = function(p10)
		-- upvalues: self (copy)
		return self[p10]
	end,
	setHooks = function(p10)
		-- upvalues: HasNextEntry (ref), OnSignalSet (ref), noop (copy), OnSignalNotify (ref), BeginComputedEval (ref), noopReturningZero (copy), EndComputedEval (ref), BeginEffectRun (ref), EndEffectRun (ref)
		local T = if p10 == nil then {} else p10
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