-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 19.3ms ]]

local Parent = script.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local PromiseModule = require(Parent.Promise)
local InstanceofFunction = LuauPolyfillModule.instanceof
local Boolean = LuauPolyfillModule.Boolean
local Error1 = LuauPolyfillModule.Error
local SetTimeoutFunction = LuauPolyfillModule.setTimeout
local Array = LuauPolyfillModule.Array
local SymbolFunction = LuauPolyfillModule.Symbol
local Module = nil
local v1 = nil
local Callback = nil
local isObservableClass = nil

local function isCallable(p1): boolean
	if typeof(p1) == "function" then
		return true
	end
	if typeof(p1) == "table" then
		local Meta = getmetatable(p1)
		
		if Meta and rawget(Meta, "__call") then
			return true
		elseif p1._isMockFunction then
			return true
		end
	end
	return false
end

local function hasSymbols(): boolean --[[ Line: 45 | Recovered 3 calls inlined by the compiler ]]
	-- upvalues: SymbolFunction (copy)
	return typeof(SymbolFunction) == "table" and typeof(getmetatable(SymbolFunction).__call) == "function"
end

local function hasSymbol(Str) --[[ Line: 50 | Recovered 1 call inlined by the compiler ]]
	-- upvalues: SymbolFunction (copy), Boolean (copy), hasSymbols (copy)
	return hasSymbols() and Boolean.toJSBoolean(SymbolFunction[Str])
end

local function getSymbol(Text) --[[ Line: 54 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: SymbolFunction (copy), Boolean (copy)
	local JSBoolean = typeof(SymbolFunction) == "table" and (typeof(getmetatable(SymbolFunction).__call) == "function" and Boolean.toJSBoolean(SymbolFunction[Text]))
	
	return if JSBoolean then SymbolFunction[Text] else "@@" .. Text
end

if hasSymbols() and (typeof(SymbolFunction) ~= "table" or typeof(getmetatable(SymbolFunction).__call) ~= "function" or not Boolean.toJSBoolean(SymbolFunction.observable)) then
	SymbolFunction.observable = SymbolFunction("observable")
end
if hasSymbol("iterator") then
	local _ = SymbolFunction.iterator
end
local Observable = getSymbol("observable")
local Species = getSymbol("species")

local function getMethod(Cleanup, Observable) --[[ Line: 72 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Error1 (copy)
	local CleanupEntry = Cleanup[Observable]
	
	if CleanupEntry == nil then
		return nil
	end
	local Flag = nil
	if typeof(CleanupEntry) == "function" then
		Flag = true
	else
		local Flag1 = false
		
		if typeof(CleanupEntry) == "table" then
			local Meta = getmetatable(CleanupEntry)
			
			if Meta and rawget(Meta, "__call") then
				Flag = true
			elseif CleanupEntry._isMockFunction then
				Flag = true
			else
				Flag1 = true
			end
		else
			Flag1 = true
		end
		if Flag1 then
			Flag = false
		end
	end
	if not Flag then
		error(Error1.new(tostring(CleanupEntry) .. " is not a function"))
	end
	return CleanupEntry
end

local function getSpecies(p1) --[[ Line: 86 | Recovered 5 calls inlined by the compiler ]]
	-- upvalues: Species (copy), Module (ref)
	local v2 = p1[Species]
	
	return if v2 == nil then Module else v2
end

local function isObservable(p1)
	-- upvalues: InstanceofFunction (copy), Module (ref)
	return InstanceofFunction(p1, Module)
end

local HostReportError = nil
HostReportError = setmetatable({}, {
	__call = function(_, p1)
		-- upvalues: HostReportError (ref), SetTimeoutFunction (copy)
		if HostReportError.log then
			HostReportError:log(p1)
		else
			SetTimeoutFunction(function()
				-- upvalues: p1 (copy)
				error(p1)
			end, 0)
		end
	end
})

local function enqueue(p1)
	-- upvalues: PromiseModule (copy), HostReportError (ref)
	PromiseModule.delay(0):doneCall(function()
		-- upvalues: p1 (copy), HostReportError (upval)
		xpcall(p1, function(Err)
			-- upvalues: HostReportError (upval)
			HostReportError(Err)
		end)
	end)
end

local function cleanupSubscription(p1)
	-- upvalues: Error1 (copy), HostReportError (ref), getMethod (copy)
	local Cleanup = p1._cleanup
	
	if Cleanup == nil then return end
	p1._cleanup = nil
	
	if not Cleanup then return end
	local Enabled = true
	local v2 = nil
	local Flag = nil
	
	if typeof(Cleanup) == "function" then
		Flag = true
	else
		local Flag1 = false
		
		if typeof(Cleanup) == "table" then
			local Meta = getmetatable(Cleanup)
			
			if Meta and rawget(Meta, "__call") then
				Flag = true
			elseif Cleanup._isMockFunction then
				Flag = true
			else
				Flag1 = true
			end
		else
			Flag1 = true
		end
		if Flag1 then
			Flag = false
		end
	end
	if Flag then
		Enabled, v36 = pcall(Cleanup)
	else
		local Unsubscribe = getMethod(Cleanup, "unsubscribe")
		if Unsubscribe then
			Enabled, v36 = pcall(Unsubscribe, Cleanup)
		end
	end
	if not Enabled then
		HostReportError(v2)
	end
end

local function closeSubscription(p1) --[[ Line: 153 | Recovered 3 calls inlined by the compiler ]]
	p1._observer = nil
	p1._queue = nil
	p1._state = "closed"
end

local function flushSubscription(p1)
	-- upvalues: Boolean (copy), Callback (ref)
	local Queue = p1._queue
	
	if not Boolean.toJSBoolean(Queue) then return end
	p1._queue = nil
	p1._state = "ready"
	
	for i = 1, #Queue do
		Callback(p1, Queue[i].type, Queue[i].value)
		
		if p1._state == "closed" then break end
	end
end

Callback = function(p2, Type, p3)
	-- upvalues: getMethod (copy), HostReportError (ref), cleanupSubscription (copy), closeSubscription (copy)
	p2._state = "running"
	local Observer = p2._observer
	local v2 = nil
	local Success, Result = pcall(getMethod, Observer, Type)
	
	if not Success then
		HostReportError(Result)
		
		return
	end
	if Type == "next" then
		if Result then
			Success, v43 = pcall(Result, Observer, p3)
		end
	elseif Type == "error" then
		closeSubscription(p2)
		
		if Result then
			Success, v43 = pcall(Result, Observer, p3)
		else
			HostReportError(p3)
		end
	elseif Type == "complete" then
		closeSubscription(p2)
		
		if Result then
			Success, v43 = pcall(Result, Observer, p3)
		end
	end
	if not Success then
		HostReportError(v2)
	end
	if p2._state == "closed" then
		cleanupSubscription(p2)
		
		return
	end
	if p2._state == "running" then
		p2._state = "ready"
	end
end

local function onNotify(Subscription, Str, Value)
	-- upvalues: flushSubscription (copy), PromiseModule (copy), HostReportError (ref), Callback (ref)
	if Subscription._state == "closed" then return end
	if Subscription._state == "buffering" then
		assert(Subscription._queue, "observable subscription queue nil during onNotify")
		table.insert(Subscription._queue, { type = Str, value = Value })
		
		return
	end
	if Subscription._state == "ready" then
		Callback(Subscription, Str, Value)
	else
		Subscription._state = "buffering"
		Subscription._queue = { { type = Str, value = Value } }
		
		local function v46()
			-- upvalues: flushSubscription (upval), Subscription (copy)
			return flushSubscription(Subscription)
		end
		
		PromiseModule.delay(0):doneCall(function()
			-- upvalues: v46 (copy), HostReportError (upval)
			xpcall(v46, function(Err)
				-- upvalues: HostReportError (upval)
				HostReportError(Err)
			end)
		end)
	end
end

local T = {}

function T.__index(p2, p3)
	-- upvalues: T (copy)
	return if p3 == "closed" then p2._state == "closed" elseif rawget(p2, p3) then rawget(p2, p3) elseif rawget(T, p3) then rawget(T, p3) else nil
end

function T.__newindex(p2, p3, p4)
	if p3 == "closed" then
		error("setting getter-only property 'closed'")
	end
	rawset(p2, p3, p4)
end

function T.new(_observer, Subscriber)
	-- upvalues: T (copy), v1 (ref)
	local Meta = setmetatable({}, T)
	Meta._cleanup = nil
	Meta._observer = _observer
	Meta._queue = nil
	Meta._state = "initializing"
	local NewResult = v1.new(Meta)
	local Success, Result = pcall(Subscriber, NewResult)
	
	if Success then
		Meta._cleanup = Result
	else
		NewResult:error(Result)
	end
	if Meta._state == "initializing" then
		Meta._state = "ready"
	end
	return Meta
end

function T:unsubscribe()
	-- upvalues: cleanupSubscription (copy), closeSubscription (copy)
	if self._state ~= "closed" then
		closeSubscription(self)
		cleanupSubscription(self)
	end
end

v1 = {}

function v1.__index(p2, p3)
	-- upvalues: v1 (ref)
	return if p3 == "closed" then p2._subscription._state == "closed" elseif rawget(v1, p3) then rawget(v1, p3) else rawget(p2, p3)
end

function v1.__newindex(p2, p3, p4)
	if p3 == "closed" then
		error("setting getter-only property 'closed'")
	end
	rawset(p2, p3, p4)
end

function v1.new(_subscription)
	-- upvalues: v1 (ref)
	return (setmetatable({ _subscription = _subscription }, v1))
end

function v1:next(p2)
	-- upvalues: onNotify (copy)
	onNotify(self._subscription, "next", p2)
end

function v1:error(p2)
	-- upvalues: onNotify (copy)
	onNotify(self._subscription, "error", p2)
end

function v1:complete()
	-- upvalues: onNotify (copy)
	onNotify(self._subscription, "complete")
end

Module = {}
Module.__index = Module

isObservableClass = function(p2): boolean
	-- upvalues: Observable (copy), Module (ref)
	return typeof(p2) == "table" and p2[Observable] == Module[Observable] and typeof((rawget(p2, "new"))) == "function"
end

function Module.new(_subscriber)
	-- upvalues: Module (ref)
	local Flag = nil
	if typeof(_subscriber) == "function" then
		Flag = true
	else
		local Flag1 = false
		
		if typeof(_subscriber) == "table" then
			local Meta = getmetatable(_subscriber)
			
			if Meta and rawget(Meta, "__call") then
				Flag = true
			elseif _subscriber._isMockFunction then
				Flag = true
			else
				Flag1 = true
			end
		else
			Flag1 = true
		end
		if Flag1 then
			Flag = false
		end
	end
	if not Flag then
		error("Observable initializer must be a function")
	end
	return (setmetatable({ _subscriber = _subscriber }, Module))
end

function Module:subscribe(Observer, p2, Complete)
	-- upvalues: T (copy)
	if typeof(Observer) ~= "table" or Observer == nil then
		Observer = {
			start = nil,
			next = Observer,
			error = p2,
			complete = Complete
		}
	end
	return (T.new(Observer, self._subscriber))
end

function Module.forEach(SubscribeResults, p2)
	-- upvalues: PromiseModule (copy), Error1 (copy)
	return PromiseModule.new(function(Callback1, Callback: (any) -> ())
		-- upvalues: p2 (copy), Error1 (upval), SubscribeResults (copy)
		local Flag = nil
		if typeof(p2) == "function" then
			Flag = true
		else
			local Flag1 = false
			
			if typeof(p2) == "table" then
				local Meta = getmetatable(p2)
				
				if Meta and rawget(Meta, "__call") then
					Flag = true
				elseif p2._isMockFunction then
					Flag = true
				else
					Flag1 = true
				end
			else
				Flag1 = true
			end
			if Flag1 then
				Flag = false
			end
		end
		if Flag then
			local SubscribeResult = nil
			
			local function done()
				-- upvalues: SubscribeResult (ref), Callback1 (copy)
				SubscribeResult:unsubscribe()
				Callback1()
			end
			
			SubscribeResult = SubscribeResults:subscribe({
				next = function(_, p3)
					-- upvalues: p2 (upval), done (copy), Callback (copy), SubscribeResult (ref)
					local Success, Result = pcall(p2, p3, done)
					
					if not Success then
						Callback(Result)
						SubscribeResult:unsubscribe()
					end
				end,
				error = function(_, p3)
					-- upvalues: Callback (copy)
					Callback(p3)
				end,
				complete = function(_)
					-- upvalues: Callback1 (copy)
					Callback1()
				end
			})
		else
			Callback(Error1.new(tostring(p2) .. " is not a function"))
		end
	end)
end

function Module.map(p2, p3)
	-- upvalues: Error1 (copy), Species (copy), Module (ref), getSpecies (copy)
	local Flag = nil
	if typeof(p3) == "function" then
		Flag = true
	else
		local Flag1 = false
		
		if typeof(p3) == "table" then
			local Meta = getmetatable(p3)
			
			if Meta and rawget(Meta, "__call") then
				Flag = true
			elseif p3._isMockFunction then
				Flag = true
			else
				Flag1 = true
			end
		else
			Flag1 = true
		end
		if Flag1 then
			Flag = false
		end
	end
	if not Flag then
		error(Error1.new(tostring(p3) .. " is not a function"))
	end
	return getSpecies(p2).new(function(p4)
		-- upvalues: p2 (copy), p3 (copy)
		return p2:subscribe({
			next = function(_, p5)
				-- upvalues: p3 (upval), p4 (copy)
				local Success, Result = pcall(p3, p5)
				
				if Success then
					p4:next(Result)
				else
					p4:error(Result)
				end
			end,
			error = function(_, p5)
				-- upvalues: p4 (copy)
				p4:error(p5)
			end,
			complete = function(_)
				-- upvalues: p4 (copy)
				p4:complete()
			end
		})
	end)
end

function Module.filter(p2, p3)
	-- upvalues: Error1 (copy), Species (copy), Module (ref), Boolean (copy), getSpecies (copy)
	local Flag = nil
	if typeof(p3) == "function" then
		Flag = true
	else
		local Flag1 = false
		
		if typeof(p3) == "table" then
			local Meta = getmetatable(p3)
			
			if Meta and rawget(Meta, "__call") then
				Flag = true
			elseif p3._isMockFunction then
				Flag = true
			else
				Flag1 = true
			end
		else
			Flag1 = true
		end
		if Flag1 then
			Flag = false
		end
	end
	if not Flag then
		error(Error1.new(tostring(p3) .. " is not a function"))
	end
	return getSpecies(p2).new(function(p4)
		-- upvalues: p2 (copy), p3 (copy), Boolean (upval)
		return p2:subscribe({
			next = function(_, p5)
				-- upvalues: p3 (upval), p4 (copy), Boolean (upval)
				local Success, Result = xpcall(p3, function(Err)
					-- upvalues: p4 (upval)
					p4:error(Err)
				end, p5)
				
				if Success and not Boolean.toJSBoolean(Result) then return end
				if Success then
					p4:next(p5)
				end
			end,
			error = function(_, p5)
				-- upvalues: p4 (copy)
				p4:error(p5)
			end,
			complete = function(_)
				-- upvalues: p4 (copy)
				p4:complete()
			end
		})
	end)
end

function Module.reduce(p2, p3, ...)
	-- upvalues: Error1 (copy), Species (copy), Module (ref), getSpecies (copy)
	local List = { p3, ... }
	local Flag = nil
	
	if typeof(p3) == "function" then
		Flag = true
	else
		local Flag1 = false
		
		if typeof(p3) == "table" then
			local Meta = getmetatable(p3)
			
			if Meta and rawget(Meta, "__call") then
				Flag = true
			elseif p3._isMockFunction then
				Flag = true
			else
				Flag1 = true
			end
		else
			Flag1 = true
		end
		if Flag1 then
			Flag = false
		end
	end
	if not Flag then
		error(Error1.new(tostring(p3) .. " is not a function"))
	end
	local Species1 = getSpecies(p2)
	local Enabled = #List > 1
	local Flag2 = false
	local Item = List[2]
	
	return Species1.new(function(p4)
		-- upvalues: p2 (copy), Flag2 (ref), Enabled (copy), Item (ref), p3 (copy), Error1 (upval)
		return p2:subscribe({
			next = function(_, p5)
				-- upvalues: Flag2 (upval), Enabled (upval), Item (upval), p3 (upval), p4 (copy)
				local NoFlag = not Flag2
				Flag2 = true
				
				if NoFlag and not Enabled then
					Item = p5
				else
					local _, Result = xpcall(p3, function(Err)
						-- upvalues: p4 (upval)
						p4:error(Err)
					end, Item, p5)
					Item = Result
				end
			end,
			error = function(_, p5)
				-- upvalues: p4 (copy)
				p4:error(p5)
			end,
			complete = function(_)
				-- upvalues: Flag2 (upval), Enabled (upval), p4 (copy), Error1 (upval), Item (upval)
				if not Flag2 and not Enabled then
					p4:error(Error1.new("Cannot reduce an empty sequence"))
				end
				p4:next(Item)
				p4:complete()
			end
		})
	end)
end

function Module.concat(p2, ...)
	-- upvalues: Species (copy), Module (ref), Boolean (copy), getSpecies (copy)
	local List = { ... }
	local Species1 = getSpecies(p2)
	
	return Species1.new(function(p3)
		-- upvalues: List (copy), Species1 (copy), p2 (copy), Boolean (upval)
		local SubscribeResult = nil
		local Count = 1
		
		local function startNext(FromResult)
			-- upvalues: SubscribeResult (ref), p3 (copy), Count (ref), List (upval), startNext (copy), Species1 (upval)
			SubscribeResult = FromResult:subscribe({
				next = function(_, p4)
					-- upvalues: p3 (upval)
					p3:next(p4)
				end,
				error = function(_, p4)
					-- upvalues: p3 (upval)
					p3:error(p4)
				end,
				complete = function(_)
					-- upvalues: Count (upval), List (upval), SubscribeResult (upval), p3 (upval), startNext (upval), Species1 (upval)
					if Count == #List + 1 then
						SubscribeResult = nil
						p3:complete()
					else
						local Count1: number = Count
						Count += 1
						startNext(Species1.from(List[Count1]))
					end
				end
			})
		end
		
		startNext(p2)
		
		return function()
			-- upvalues: Boolean (upval), SubscribeResult (ref)
			if Boolean.toJSBoolean(SubscribeResult) then
				SubscribeResult:unsubscribe()
				SubscribeResult = nil
			end
		end
	end)
end

function Module.flatMap(p2, p3)
	-- upvalues: Error1 (copy), Species (copy), Module (ref), Boolean (copy), Array (copy), getSpecies (copy)
	local CompleteIfDone = nil
	local Flag = nil
	
	if typeof(p3) == "function" then
		Flag = true
	else
		local Flag1 = false
		
		if typeof(p3) == "table" then
			local Meta = getmetatable(p3)
			
			if Meta and rawget(Meta, "__call") then
				Flag = true
			elseif p3._isMockFunction then
				Flag = true
			else
				Flag1 = true
			end
		else
			Flag1 = true
		end
		if Flag1 then
			Flag = false
		end
	end
	if not Flag then
		error(Error1.new(tostring(p3) .. " is not a function"))
	end
	local Species1 = getSpecies(p2)
	
	return Species1.new(function(p4)
		-- upvalues: p2 (copy), Boolean (upval), p3 (copy), Species1 (copy), Array (upval), CompleteIfDone (ref)
		local SubscribeResults = {}
		local SubscribeResult = p2:subscribe({
			next = function(_, p5)
				-- upvalues: Boolean (upval), p3 (upval), p4 (copy), Species1 (upval), Array (upval), SubscribeResults (copy), CompleteIfDone (upval)
				if Boolean.toJSBoolean(p3) then
					local _
					_, p90 = xpcall(p3, function(Err)
						-- upvalues: p4 (upval)
						p4:error(Err)
					end, p5)
				end
				local SubscribeResult = nil
				SubscribeResult = Species1.from(p5):subscribe({
					next = function(_, p6)
						-- upvalues: p4 (upval)
						p4:next(p6)
					end,
					error = function(_, p6)
						-- upvalues: p4 (upval)
						p4:error(p6)
					end,
					complete = function(_)
						-- upvalues: Array (upval), SubscribeResults (upval), SubscribeResult (ref), CompleteIfDone (upval)
						local IndexOfResult: number = Array.indexOf(SubscribeResults, SubscribeResult)
						
						if IndexOfResult >= 1 then
							Array.splice(SubscribeResults, IndexOfResult, 1)
						end
						CompleteIfDone()
					end
				})
				table.insert(SubscribeResults, SubscribeResult)
				
				return nil
			end,
			error = function(_, p5)
				-- upvalues: p4 (copy)
				p4:error(p5)
			end,
			complete = function(_)
				-- upvalues: CompleteIfDone (upval)
				CompleteIfDone()
			end
		})
		
		CompleteIfDone = function()
			-- upvalues: SubscribeResult (copy), SubscribeResults (copy), p4 (copy)
			if SubscribeResult.closed and #SubscribeResults == 0 then
				p4:complete()
			end
		end
		
		return function()
			-- upvalues: Array (upval), SubscribeResults (copy), SubscribeResult (copy)
			Array.forEach(SubscribeResults, function(p5)
				return p5:unsubscribe()
			end)
			SubscribeResult:unsubscribe()
		end
	end)
end

Module[Observable] = function(p2)
	return p2
end

function Module.from(p2, p3)
	-- upvalues: isObservableClass (ref), Module (ref), Error1 (copy), Observable (copy), InstanceofFunction (copy), Array (copy), PromiseModule (copy), HostReportError (ref), getMethod (copy)
	local v2 = nil
	local v3 = nil
	
	if isObservableClass(p2) then
		v3 = p2
		v2 = p3
	else
		v3 = Module
		v2 = p2
	end
	if v2 == nil then
		error(Error1.new(tostring(v2) .. " is not an object"))
	end
	local GetResult = getMethod(v2, Observable)
	if GetResult then
		local Result = GetResult(v2)
		
		if InstanceofFunction(Result, Module) and Result.new == v3.new then
			return Result
		else
			return v3.new(function(p4)
				-- upvalues: Result (copy)
				return Result:subscribe(p4)
			end)
		end
	elseif Array.isArray(v2) then
		return Module.new(function(p4)
			-- upvalues: v2 (ref), PromiseModule (upval), HostReportError (upval)
			local function v103()
				-- upvalues: p4 (copy), v2 (upval)
				if p4.closed then return end
				for _, Value in pairs(v2) do
					p4:next(Value)
					
					if p4.closed then return end
				end
				p4:complete()
			end
			
			PromiseModule.delay(0):doneCall(function()
				-- upvalues: v103 (copy), HostReportError (upval)
				xpcall(v103, function(Err)
					-- upvalues: HostReportError (upval)
					HostReportError(Err)
				end)
			end)
		end)
	else
		error(Error1.new(tostring(v2) .. " is not observable"))
	end
end

function Module.of(p4, ...)
	-- upvalues: isObservableClass (ref), Module (ref), PromiseModule (copy), HostReportError (ref)
	local List = nil
	local v4 = nil
	
	if isObservableClass(p4) then
		v4 = p4
		List = { ... }
	else
		v4 = Module
		List = { p4, ... }
	end
	return v4.new(function(p5)
		-- upvalues: List (ref), PromiseModule (upval), HostReportError (upval)
		local function v107()
			-- upvalues: p5 (copy), List (upval)
			if p5.closed then return end
			for _, Value in ipairs(List) do
				p5:next(Value)
				
				if p5.closed then return end
			end
			p5:complete()
		end
		
		PromiseModule.delay(0):doneCall(function()
			-- upvalues: v107 (copy), HostReportError (upval)
			xpcall(v107, function(Err)
				-- upvalues: HostReportError (upval)
				HostReportError(Err)
			end)
		end)
	end)
end

if hasSymbols() then
	Module[SymbolFunction("extensions")] = { symbol = Observable, hostReportError = HostReportError }
end
return { Observable = Module }