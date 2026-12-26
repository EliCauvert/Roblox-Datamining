-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 33.7ms ]]

local Metatable = { __mode = "k" }
local Success, Result = pcall(game.DefineFastFlag, game, "ReducePromiseTaskDefer", false)

if not Success then
	Result = false
end
local function isCallable(Callback): boolean
	if type(Callback) == "function" then
		return true
	end
	if type(Callback) == "table" then
		local Meta = getmetatable(Callback)
		
		if Meta and type((rawget(Meta, "__call"))) == "function" then
			return true
		end
	end
	return false
end

local function makeEnum(Str, List)
	local T = {}
	
	for _, Value in ipairs(List) do
		T[Value] = Value
	end
	return (setmetatable(T, {
		__index = function(_, p1)
			-- upvalues: Str (copy)
			error(string.format("%s is not in %s!", p1, Str), 2)
		end,
		__newindex = function()
			-- upvalues: Str (copy)
			error(string.format("Creating new members in %s is not allowed!", Str), 2)
		end
	}))
end

local Module1 = nil
Module1 = {
	Kind = makeEnum("Promise.Error.Kind", {
		"ExecutionError",
		"AlreadyCancelled",
		"NotResolvedInTime",
		"TimedOut"
	})
}
Module1.__index = Module1

function Module1.new(p1, Parent)
	-- upvalues: Module1 (ref)
	local p2 = p1 or {}
	
	return (setmetatable({
		error = tostring(p2.error) or "[This error has no error text.]",
		trace = p2.trace,
		context = p2.context,
		kind = p2.kind,
		parent = Parent,
		createdTick = os.clock(),
		createdTrace = debug.traceback()
	}, Module1))
end

function Module1.is(p1): boolean
	if type(p1) == "table" then
		local Meta = getmetatable(p1)
		
		if type(Meta) == "table" then
			return rawget(p1, "error") ~= nil and type((rawget(Meta, "extend"))) == "function"
		end
	end
	return false
end

function Module1:isKind(ExecutionError): boolean
	-- upvalues: Module1 (ref)
	assert(ExecutionError ~= nil, "Argument #2 to Promise.Error.isKind must not be nil")
	
	return Module1.is(self) and self.kind == ExecutionError
end

function Module1:extend(p1)
	-- upvalues: Module1 (ref)
	local p2 = p1 or {}
	p2.kind = p2.kind or self.kind
	
	return Module1.new(p2, self)
end

function Module1.getErrorChain(p1)
	local Parents = { p1 }
	while Parents[#Parents].parent do
		table.insert(Parents, Parents[#Parents].parent)
	end
	return Parents
end

function Module1:__tostring(): string
	local List = {
		string.format("-- Promise.Error(%s) --", self.kind or "?")
	}
	
	for _, Value in ipairs(self:getErrorChain()) do
		table.insert(List, table.concat({ Value.trace or Value.error, Value.context }, "\n"))
	end
	return table.concat(List, "\n")
end

local function pack(...)
	return select("#", ...), { ... }
end

local function packResult(Success, ...)
	return Success, select("#", ...), { ... }
end

local function makeErrorHandler(p2)
	-- upvalues: Module1 (ref)
	assert(p2 ~= nil, "traceback is nil")
	
	return function(Err)
		-- upvalues: Module1 (upval), p2 (copy)
		if type(Err) == "table" then
			return Err
		else
			return Module1.new({
				error = Err,
				kind = Module1.Kind.ExecutionError,
				trace = debug.traceback(tostring(Err), 2),
				context = "Promise created at:\n\n" .. p2
			})
		end
	end
end

local function runExecutor(Source, p2, ...)
	-- upvalues: packResult (copy), Module1 (ref)
	assert(Source ~= nil, "traceback is nil")
	
	return packResult(xpcall(p2, function(Err)
		-- upvalues: Module1 (upval), Source (copy)
		if type(Err) == "table" then
			return Err
		else
			return Module1.new({
				error = Err,
				kind = Module1.Kind.ExecutionError,
				trace = debug.traceback(tostring(Err), 2),
				context = "Promise created at:\n\n" .. Source
			})
		end
	end, ...))
end

local function createAdvancer(p2, p3, p4, p5)
	-- upvalues: runExecutor (copy)
	return function(...)
		-- upvalues: runExecutor (upval), p2 (copy), p3 (copy), p4 (copy), p5 (copy)
		local v1, v2, v3 = runExecutor(p2, p3, ...)
		
		if v1 then
			p4(unpack(v3, 1, v2))
		else
			p5(v3[1])
		end
	end
end

local function isEmpty(QueuedReject): boolean --[[ Line: 197 | Recovered 1 call inlined by the compiler ]]
	return next(QueuedReject) == nil
end

local Module = {
	Error = Module1,
	Status = makeEnum("Promise.Status", { "Started", "Resolved", "Rejected", "Cancelled" }),
	_getTime = os.clock,
	_timeEvent = game:GetService("RunService").Heartbeat,
	_unhandledRejectionCallbacks = {},
	prototype = {}
}
Module.__index = Module.prototype

function Module._new(Traceback, p2, Parent)
	-- upvalues: Module (copy), Metatable (copy), runExecutor (copy)
	if Parent ~= nil and not Module.is(Parent) then
		error("Argument #2 to Promise.new must be a promise or nil", 2)
	end
	local Data = {
		_thread = nil,
		_values = nil,
		_valuesLength = -1,
		_unhandledRejection = true,
		_cancellationHook = nil,
		_source = Traceback,
		_status = Module.Status.Started,
		_queuedResolve = {},
		_queuedReject = {},
		_queuedFinally = {},
		_parent = Parent,
		_consumers = setmetatable({}, Metatable)
	}
	
	if Parent and Parent._status == Module.Status.Started then
		Parent._consumers[Data] = true
	end
	setmetatable(Data, Module)
	
	local function resolve(...)
		-- upvalues: Data (copy)
		Data:_resolve(...)
	end
	
	local function reject(...)
		-- upvalues: Data (copy)
		Data:_reject(...)
	end
	
	local function onCancel(Callback: () -> ()): boolean
		-- upvalues: Data (copy), Module (upval)
		if Callback then
			if Data._status == Module.Status.Cancelled then
				Callback()
			else
				Data._cancellationHook = Callback
			end
		end
		return Data._status == Module.Status.Cancelled
	end
	
	Data._thread = coroutine.create(function()
		-- upvalues: runExecutor (upval), Data (copy), p2 (copy), resolve (copy), reject (copy), onCancel (copy)
		local RunExecutorResult, _, RunExecutorResult3 = runExecutor(Data._source, p2, resolve, reject, onCancel)
		
		if not RunExecutorResult then
			reject(RunExecutorResult3[1])
		end
	end)
	task.spawn(Data._thread)
	
	return Data
end

function Module.new(p2)
	-- upvalues: Module (copy)
	return Module._new(debug.traceback(nil, 2), p2)
end

function Module:__tostring(): string
	return string.format("Promise(%s)", self._status)
end

function Module.defer(p2)
	-- upvalues: Module (copy), runExecutor (copy)
	local Traceback = debug.traceback(nil, 2)
	
	return (Module._new(Traceback, function(p3, Callback, p4)
		-- upvalues: Module (upval), runExecutor (upval), Traceback (copy), p2 (copy)
		local Connection = nil
		Connection = Module._timeEvent:Connect(function()
			-- upvalues: Connection (ref), runExecutor (upval), Traceback (upval), p2 (upval), p3 (copy), Callback (copy), p4 (copy)
			Connection:Disconnect()
			local RunExecutorResult, _, RunExecutorResult3 = runExecutor(Traceback, p2, p3, Callback, p4)
			
			if not RunExecutorResult then
				Callback(RunExecutorResult3[1])
			end
		end)
	end))
end

Module.async = Module.defer

function Module.resolve(...)
	-- upvalues: pack (copy), Module (copy)
	local PackResult, PackResult2 = pack(...)
	
	return Module._new(debug.traceback(nil, 2), function(Callback: (any) -> ())
		-- upvalues: PackResult2 (copy), PackResult (copy)
		Callback(unpack(PackResult2, 1, PackResult))
	end)
end

function Module.reject(...)
	-- upvalues: pack (copy), Module (copy)
	local PackResult, PackResult2 = pack(...)
	
	return Module._new(debug.traceback(nil, 2), function(_, Callback: (any) -> ())
		-- upvalues: PackResult2 (copy), PackResult (copy)
		Callback(unpack(PackResult2, 1, PackResult))
	end)
end

function Module._try(Traceback, Callback, ...)
	-- upvalues: pack (copy), Module (copy)
	local PackResult, PackResult2 = pack(...)
	
	return Module._new(Traceback, function(Callback1: (any) -> ())
		-- upvalues: Callback (copy), PackResult2 (copy), PackResult (copy)
		Callback1(Callback(unpack(PackResult2, 1, PackResult)))
	end)
end

function Module.try(p2, ...)
	-- upvalues: Module (copy)
	return Module._try(debug.traceback(nil, 2), p2, ...)
end

function Module._all(Traceback, List, p2)
	-- upvalues: Module (copy)
	if type(List) ~= "table" then
		error(string.format("Please pass a list of promises to %s", "Promise.all"), 3)
	end
	for i, Value in pairs(List) do
		if not Module.is(Value) then
			error(string.format("Non-promise value passed into %s at index %s", "Promise.all", (tostring(i))), 3)
		end
	end
	if #List == 0 or p2 == 0 then
		return Module.resolve({})
	else
		return Module._new(Traceback, function(Callback1, Callback2, Callback: (any) -> ())
			-- upvalues: p2 (copy), List (copy)
			local T = {}
			local T1 = {}
			local Index = 0
			local Count = 0
			local Flag = false
			
			local function resolveOne(Key, ...)
				-- upvalues: Flag (ref), Index (ref), p2 (upval), T (copy), List (upval), Callback1 (copy), T1 (copy)
				if Flag then return end
				Index += 1
				
				if p2 == nil then
					T[Key] = (...)
				else
					T[Index] = (...)
				end
				if (p2 or #List) <= Index then
					Flag = true
					Callback1(T)
					
					for _, Value in ipairs(T1) do
						Value:cancel()
					end
				end
			end
			
			Callback(function()
				-- upvalues: T1 (copy)
				for _, Value in ipairs(T1) do
					Value:cancel()
				end
			end)
			
			for i, Promise in ipairs(List) do
				T1[i] = Promise:andThen(function(...)
					-- upvalues: resolveOne (copy), i (copy)
					resolveOne(i, ...)
				end, function(...)
					-- upvalues: Count (ref), p2 (upval), List (upval), T1 (copy), Flag (ref), Callback2 (copy)
					Count += 1
					
					if p2 == nil or #List - Count < p2 then
						for _, Value in ipairs(T1) do
							Value:cancel()
						end
						Flag = true
						Callback2(...)
					end
				end)
			end
			if Flag then
				for _, Value in ipairs(T1) do
					Value:cancel()
				end
			end
		end)
	end
end

function Module.all(...)
	-- upvalues: Module (copy)
	local List = { ... }
	
	if type(List[1]) == "table" and not Module.is(List[1]) then
		List = List[1]
	end
	return Module._all(debug.traceback(nil, 2), List)
end

function Module.fold(p3, Callback, p4)
	-- upvalues: Module (copy)
	assert(type(p3) == "table", "Bad argument #1 to Promise.fold: must be a table")
	local Flag = nil
	
	if type(Callback) == "function" then
		Flag = true
	else
		local Flag1 = false
		
		if type(Callback) == "table" then
			local Meta = getmetatable(Callback)
			
			if Meta and type((rawget(Meta, "__call"))) == "function" then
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
	assert(Flag, "Bad argument #2 to Promise.fold: must be a function")
	local ResolveResult = Module.resolve(p4)
	
	return Module.each(p3, function(p5, p6)
		-- upvalues: ResolveResult (ref), Callback (copy)
		ResolveResult = ResolveResult:andThen(function(Result)
			-- upvalues: Callback (upval), p5 (copy), p6 (copy)
			return Callback(Result, p5, p6)
		end)
	end):andThen(function()
		-- upvalues: ResolveResult (ref)
		return ResolveResult
	end)
end

function Module.some(p3, p4)
	-- upvalues: Module (copy)
	assert(type(p4) == "number", "Bad argument #2 to Promise.some: must be a number")
	
	return Module._all(debug.traceback(nil, 2), p3, p4)
end

function Module.any(p3)
	-- upvalues: Module (copy)
	return Module._all(debug.traceback(nil, 2), p3, 1):andThen(function(Entry)
		return Entry[1]
	end)
end

function Module.allSettled(List)
	-- upvalues: Module (copy)
	if type(List) ~= "table" then
		error(string.format("Please pass a list of promises to %s", "Promise.allSettled"), 2)
	end
	for i, Value in pairs(List) do
		if not Module.is(Value) then
			error(string.format("Non-promise value passed into %s at index %s", "Promise.allSettled", (tostring(i))), 2)
		end
	end
	if #List == 0 then
		return Module.resolve({})
	else
		return Module._new(debug.traceback(nil, 2), function(Callback1, _, Callback: (any) -> ())
			-- upvalues: List (copy)
			local T = {}
			local T1 = {}
			local Count = 0
			
			local function resolveOne(Key, ...)
				-- upvalues: Count (ref), T (copy), List (upval), Callback1 (copy)
				Count += 1
				T[Key] = (...)
				
				if #List <= Count then
					Callback1(T)
				end
			end
			
			Callback(function()
				-- upvalues: T1 (copy)
				for _, Value in ipairs(T1) do
					Value:cancel()
				end
			end)
			
			for i, Promise in ipairs(List) do
				T1[i] = Promise:finally(function(...)
					-- upvalues: resolveOne (copy), i (copy)
					resolveOne(i, ...)
				end)
			end
		end)
	end
end

function Module.race(List)
	-- upvalues: Module (copy)
	assert(type(List) == "table", string.format("Please pass a list of promises to %s", "Promise.race"))
	
	for i, Value in pairs(List) do
		assert(Module.is(Value), string.format("Non-promise value passed into %s at index %s", "Promise.race", (tostring(i))))
	end
	return Module._new(debug.traceback(nil, 2), function(p3, p4, Callback)
		-- upvalues: List (copy)
		local T = {}
		local Flag = false
		
		local function cancel() --[[ Line: 802 | Recovered 2 calls inlined by the compiler ]]
			-- upvalues: T (copy)
			for _, Value in ipairs(T) do
				Value:cancel()
			end
		end
		
		local function finalize(Callback)
			-- upvalues: T (copy), Flag (ref), cancel (copy)
			return function(...)
				-- upvalues: T (upval), Flag (upval), Callback (copy), cancel (upval)
				cancel()
				Flag = true
				
				return Callback(...)
			end
		end
		
		if Callback(function(...)
			-- upvalues: T (copy), Flag (ref), p4 (copy)
			cancel()
			Flag = true
			
			return p4(...)
		end) then return end
		for i, Promise in ipairs(List) do
			T[i] = Promise:andThen(function(...)
				-- upvalues: T (copy), Flag (ref), p3 (copy)
				cancel()
				Flag = true
				
				return p3(...)
			end, function(...)
				-- upvalues: T (copy), Flag (ref), p4 (copy)
				cancel()
				Flag = true
				
				return p4(...)
			end)
		end
		if Flag then
			cancel()
		end
	end)
end

function Module.each(Promises, Callback)
	-- upvalues: Module (copy), Module1 (ref)
	assert(type(Promises) == "table", string.format("Please pass a list of promises to %s", "Promise.each"))
	local Flag = nil
	
	if type(Callback) == "function" then
		Flag = true
	else
		local Flag1 = false
		
		if type(Callback) == "table" then
			local Meta = getmetatable(Callback)
			
			if Meta and type((rawget(Meta, "__call"))) == "function" then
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
	assert(Flag, string.format("Please pass a handler function to %s!", "Promise.each"))
	
	return Module._new(debug.traceback(nil, 2), function(Callback2: (any) -> (), Callback3, Callback1: (any) -> ())
		-- upvalues: Promises (copy), Module (upval), Module1 (upval), Callback (copy)
		local T = {}
		local List = {}
		local Flag = false
		
		local function cancel() --[[ Line: 896 | Recovered 5 calls inlined by the compiler ]]
			-- upvalues: List (copy)
			for _, Value in ipairs(List) do
				Value:cancel()
			end
		end
		
		Callback1(function()
			-- upvalues: Flag (ref), List (copy), cancel (copy)
			Flag = true
			cancel()
		end)
		local Promises1 = {}
		
		for i, Promis in ipairs(Promises) do
			if not Module.is(Promis) then
				Promises1[i] = Promis
				continue
			end
			if Promis:getStatus() == Module.Status.Cancelled then
				cancel()
				return Callback3(Module1.new({
					error = "Promise is cancelled",
					kind = Module1.Kind.AlreadyCancelled,
					context = string.format("The Promise that was part of the array at index %d passed into Promise.each was already cancelled when Promise.each began.\n\nThat Promise was created at:\n\n%s", i, Promis._source)
				}))
			end
			if Promis:getStatus() == Module.Status.Rejected then
				cancel()
				return Callback3(select(2, Promis:await()))
			else
				local v1 = Promis:andThen(function(...)
					return ...
				end)
				table.insert(List, v1)
				Promises1[i] = v1
			end
		end
		local v2 = nil
		local Promise = nil
		for i, Promise in ipairs(Promises1) do
			if Module.is(Promise) then
				local v3
				v3, Promise = Promise:await()
				
				if not v3 then
					cancel()
					return Callback3(Promise)
				end
			end
			if Flag then return end
			local ResolveResult = Module.resolve(Callback(Promise, i))
			table.insert(List, ResolveResult)
			local v4
			v4, v79 = ResolveResult:await()
			
			if v4 then
				T[i] = v2
			else
				cancel()
				return Callback3(v2)
			end
		end
		Callback2(T)
	end)
end

function Module:is(): boolean
	-- upvalues: Module (copy)
	if type(self) ~= "table" then
		return false
	end
	local Meta = getmetatable(self)
	
	if Meta == Module then
		return true
	end
	if Meta == nil then
		local AndThenFunction = self.andThen
		
		if type(AndThenFunction) == "function" then
			return true
		end
		if type(AndThenFunction) == "table" then
			local Meta1 = getmetatable(AndThenFunction)
			
			if Meta1 and type((rawget(Meta1, "__call"))) == "function" then
				return true
			end
		end
		return false
	else
		if type(Meta) == "table" and type((rawget(Meta, "__index"))) == "table" then
			local RawValue = rawget(rawget(Meta, "__index"), "andThen")
			local Flag = nil
			
			if type(RawValue) == "function" then
				Flag = true
			else
				local Flag1 = false
				
				if type(RawValue) == "table" then
					local Meta2 = getmetatable(RawValue)
					
					if Meta2 and type((rawget(Meta2, "__call"))) == "function" then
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
				return true
			end
		end
		return false
	end
end

function Module.promisify(p5)
	-- upvalues: Module (copy)
	return function(...)
		-- upvalues: Module (upval), p5 (copy)
		return Module._try(debug.traceback(nil, 2), p5, ...)
	end
end

local Previous = nil
local Connection = nil

function Module.delay(A: number)
	-- upvalues: Module (copy), Connection (ref), Previous (ref)
	assert(type(A) == "number", "Bad argument #1 to Promise.delay, must be a number.")
	
	if not (A >= 1 / 60 and A ~= math.huge) then
		A = 1 / 60
	end
	return Module._new(debug.traceback(nil, 2), function(Resolve, _, Callback: (any) -> ())
		-- upvalues: Module (upval), A (ref), Connection (upval), Previous (upval)
		local Time = Module._getTime()
		local NewTime = Time + A
		local Previous1 = { resolve = Resolve, startTime = Time, endTime = NewTime }
		
		if Connection == nil then
			Previous = Previous1
			Connection = Module._timeEvent:Connect(function()
				-- upvalues: Module (upval), Previous (upval), Connection (upval)
				local Time = Module._getTime()
				while Previous ~= nil and Previous.endTime < Time do
					local Previous1 = Previous
					Previous = Previous1.next
					
					if Previous == nil then
						Connection:Disconnect()
						Connection = nil
					else
						Previous.previous = nil
					end
					Previous1.resolve(Module._getTime() - Previous1.startTime)
				end
			end)
		elseif Previous.endTime < NewTime then
			local Previous2 = Previous
			local Next1 = Previous2.next
			while Next1 ~= nil and Next1.endTime < NewTime do
				Previous2 = Next1
				Next1 = Previous2.next
			end
			Previous2.next = Previous1
			Previous1.previous = Previous2
			
			if Next1 ~= nil then
				Previous1.next = Next1
				Next1.previous = Previous1
			end
		else
			Previous1.next = Previous
			Previous.previous = Previous1
			Previous = Previous1
		end
		Callback(function()
			-- upvalues: Previous1 (copy), Previous (upval), Connection (upval)
			local Next1 = Previous1.next
			
			if Previous == Previous1 then
				if Next1 == nil then
					Connection:Disconnect()
					Connection = nil
				else
					Next1.previous = nil
				end
				Previous = Next1
			else
				local Previous2 = Previous1.previous
				Previous2.next = Next1
				
				if Next1 ~= nil then
					Next1.previous = Previous2
				end
			end
		end)
	end)
end

function Module.prototype.timeout(p5, p6, p7)
	-- upvalues: Module (copy), Module1 (ref)
	local Traceback = debug.traceback(nil, 2)
	
	return Module.race({
		Module.delay(p6):andThen(function()
			-- upvalues: Module (upval), p7 (copy), Module1 (upval), p6 (copy), Traceback (copy)
			return Module.reject(p7 == nil and Module1.new({
				error = "Timed out",
				kind = Module1.Kind.TimedOut,
				context = string.format("Timeout of %d seconds exceeded.\n:timeout() called at:\n\n%s", p6, Traceback)
			}) or p7)
		end),
		p5
	})
end

function Module.prototype.getStatus(p5)
	return p5._status
end

function Module.prototype._andThen(Parent, Traceback, p5, p6)
	-- upvalues: Module (copy), runExecutor (copy), Module1 (ref)
	Parent._unhandledRejection = false
	
	return Module._new(Traceback, function(p7, Callback2: (any) -> ())
		-- upvalues: p5 (copy), Traceback (copy), runExecutor (upval), p6 (copy), Parent (copy), Module (upval), Module1 (upval)
		local Callback: (any) -> () = if p5 then function(...)
			-- upvalues: runExecutor (upval), Traceback (copy), p5 (copy), p7 (copy), Callback2 (copy)
			local v5, v6, v7 = runExecutor(Traceback, p5, ...)
			
			if v5 then
				p7(unpack(v7, 1, v6))
			else
				Callback2(v7[1])
			end
		end else p7
		local Callback1: (any) -> () = if p6 then function(...)
			-- upvalues: runExecutor (upval), Traceback (copy), p6 (copy), p7 (copy), Callback2 (copy)
			local v5, v6, v7 = runExecutor(Traceback, p6, ...)
			
			if v5 then
				p7(unpack(v7, 1, v6))
			else
				Callback2(v7[1])
			end
		end else Callback2
		
		if Parent._status == Module.Status.Started then
			table.insert(Parent._queuedResolve, Callback)
			table.insert(Parent._queuedReject, Callback1)
			
			return
		end
		if Parent._status == Module.Status.Resolved then
			Callback(unpack(Parent._values, 1, Parent._valuesLength))
			
			return
		end
		if Parent._status == Module.Status.Rejected then
			Callback1(unpack(Parent._values, 1, Parent._valuesLength))
			
			return
		end
		if Parent._status == Module.Status.Cancelled then
			Callback2(Module1.new({
				error = "Promise is cancelled",
				kind = Module1.Kind.AlreadyCancelled,
				context = "Promise created at\n\n" .. Traceback
			}))
		end
	end, Parent)
end

function Module.prototype.andThen(p5, Callback, Callback1)
	local Flag = true
	
	if Callback ~= nil then
		if type(Callback) == "function" then
			Flag = true
		else
			local Flag1 = false
			
			if type(Callback) == "table" then
				local Meta = getmetatable(Callback)
				
				if Meta and type((rawget(Meta, "__call"))) == "function" then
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
	end
	assert(Flag, string.format("Please pass a handler function to %s!", "Promise:andThen"))
	local Flag2 = true
	
	if Callback1 ~= nil then
		if type(Callback1) == "function" then
			Flag2 = true
		else
			local Flag3 = false
			
			if type(Callback1) == "table" then
				local Meta = getmetatable(Callback1)
				
				if Meta and type((rawget(Meta, "__call"))) == "function" then
					Flag2 = true
				else
					Flag3 = true
				end
			else
				Flag3 = true
			end
			if Flag3 then
				Flag2 = false
			end
		end
	end
	assert(Flag2, string.format("Please pass a handler function to %s!", "Promise:andThen"))
	
	return p5:_andThen(debug.traceback(nil, 2), Callback, Callback1)
end

function Module.prototype.andThenAsync(p5, Callback, Callback1)
	-- upvalues: pack (copy), Module (copy)
	local Flag = true
	
	if Callback ~= nil then
		if type(Callback) == "function" then
			Flag = true
		else
			local Flag1 = false
			
			if type(Callback) == "table" then
				local Meta = getmetatable(Callback)
				
				if Meta and type((rawget(Meta, "__call"))) == "function" then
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
	end
	assert(Flag, string.format("Please pass a handler function to %s!", "Promise:andThenAsync"))
	local Flag2 = true
	
	if Callback1 ~= nil then
		if type(Callback1) == "function" then
			Flag2 = true
		else
			local Flag3 = false
			
			if type(Callback1) == "table" then
				local Meta = getmetatable(Callback1)
				
				if Meta and type((rawget(Meta, "__call"))) == "function" then
					Flag2 = true
				else
					Flag3 = true
				end
			else
				Flag3 = true
			end
			if Flag3 then
				Flag2 = false
			end
		end
	end
	assert(Flag2, string.format("Please pass a handler function to %s!", "Promise:andThenAsync"))
	
	return p5:_andThen(debug.traceback(nil, 2), function(...)
		-- upvalues: pack (upval), Module (upval)
		local PackResult, PackResult2 = pack(...)
		
		return Module.defer(function(Callback: (any) -> ())
			-- upvalues: PackResult2 (copy), PackResult (copy)
			Callback(unpack(PackResult2, 1, PackResult))
		end)
	end, function(...)
		-- upvalues: pack (upval), Module (upval)
		local PackResult, PackResult2 = pack(...)
		
		return Module.defer(function(_, Callback: (any) -> ())
			-- upvalues: PackResult2 (copy), PackResult (copy)
			Callback(unpack(PackResult2, 1, PackResult))
		end)
	end):andThen(Callback, Callback1)
end

function Module.prototype.catch(p5, Callback)
	local Flag = true
	
	if Callback ~= nil then
		if type(Callback) == "function" then
			Flag = true
		else
			local Flag1 = false
			
			if type(Callback) == "table" then
				local Meta = getmetatable(Callback)
				
				if Meta and type((rawget(Meta, "__call"))) == "function" then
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
	end
	assert(Flag, string.format("Please pass a handler function to %s!", "Promise:catch"))
	
	return p5:_andThen(debug.traceback(nil, 2), nil, Callback)
end

function Module.prototype.tap(p5, Callback)
	-- upvalues: Module (copy), pack (copy)
	local Flag = nil
	if type(Callback) == "function" then
		Flag = true
	else
		local Flag1 = false
		
		if type(Callback) == "table" then
			local Meta = getmetatable(Callback)
			
			if Meta and type((rawget(Meta, "__call"))) == "function" then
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
	assert(Flag, string.format("Please pass a handler function to %s!", "Promise:tap"))
	
	return p5:_andThen(debug.traceback(nil, 2), function(...)
		-- upvalues: Callback (copy), Module (upval), pack (upval)
		local CallbackResult = Callback(...)
		
		if Module.is(CallbackResult) then
			local PackResult, PackResult2 = pack(...)
			
			return CallbackResult:andThen(function()
				-- upvalues: PackResult2 (copy), PackResult (copy)
				return unpack(PackResult2, 1, PackResult)
			end)
		else
			return ...
		end
	end)
end

function Module.prototype.andThenCall(p5, Callback, ...)
	-- upvalues: pack (copy)
	local Flag = nil
	if type(Callback) == "function" then
		Flag = true
	else
		local Flag1 = false
		
		if type(Callback) == "table" then
			local Meta = getmetatable(Callback)
			
			if Meta and type((rawget(Meta, "__call"))) == "function" then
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
	assert(Flag, string.format("Please pass a handler function to %s!", "Promise:andThenCall"))
	local PackResult, PackResult2 = pack(...)
	
	return p5:_andThen(debug.traceback(nil, 2), function()
		-- upvalues: Callback (copy), PackResult2 (copy), PackResult (copy)
		return Callback(unpack(PackResult2, 1, PackResult))
	end)
end

function Module.prototype.andThenReturn(p5, ...)
	-- upvalues: pack (copy)
	local PackResult, PackResult2 = pack(...)
	
	return p5:_andThen(debug.traceback(nil, 2), function()
		-- upvalues: PackResult2 (copy), PackResult (copy)
		return unpack(PackResult2, 1, PackResult)
	end)
end

function Module.prototype.cancel(p5)
	-- upvalues: Module (copy)
	if p5._status ~= Module.Status.Started then return end
	p5._status = Module.Status.Cancelled
	
	if p5._cancellationHook then
		p5._cancellationHook()
	end
	coroutine.close(p5._thread)
	
	if p5._parent then
		p5._parent:_consumerCancelled(p5)
	end
	for Consumer in pairs(p5._consumers) do
		Consumer:cancel()
	end
	p5:_finalize()
end

function Module.prototype._consumerCancelled(p6, p7)
	-- upvalues: Module (copy)
	if p6._status ~= Module.Status.Started then return end
	p6._consumers[p7] = nil
	
	if next(p6._consumers) == nil then
		p6:cancel()
	end
end

function Module.prototype._finally(Parent, Traceback, p6, p7)
	-- upvalues: Module (copy), runExecutor (copy)
	if not p7 then
		Parent._unhandledRejection = false
	end
	return Module._new(Traceback, function(Callback2, Callback1)
		-- upvalues: p6 (copy), Traceback (copy), runExecutor (upval), p7 (copy), Parent (copy), Module (upval)
		local Callback: (any) -> () = if p6 then function(...)
			-- upvalues: runExecutor (upval), Traceback (copy), p6 (copy), Callback2 (copy), Callback1 (copy)
			local v5, v6, v7 = runExecutor(Traceback, p6, ...)
			
			if v5 then
				Callback2(unpack(v7, 1, v6))
			else
				Callback1(v7[1])
			end
		end else Callback2
		
		if p7 then
			local Callback3 = Callback
			
			Callback = function(...)
				-- upvalues: Parent (upval), Module (upval), Callback2 (copy), Callback3 (copy)
				if Parent._status == Module.Status.Rejected then
					return Callback2(Parent)
				else
					return Callback3(...)
				end
			end
		end
		if Parent._status == Module.Status.Started then
			table.insert(Parent._queuedFinally, Callback)
		else
			Callback(Parent._status)
		end
	end, Parent)
end

function Module.prototype.finally(p6, Callback)
	local Flag = true
	
	if Callback ~= nil then
		if type(Callback) == "function" then
			Flag = true
		else
			local Flag1 = false
			
			if type(Callback) == "table" then
				local Meta = getmetatable(Callback)
				
				if Meta and type((rawget(Meta, "__call"))) == "function" then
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
	end
	assert(Flag, string.format("Please pass a handler function to %s!", "Promise:finally"))
	
	return p6:_finally(debug.traceback(nil, 2), Callback)
end

function Module.prototype.finallyCall(p6, Callback, ...)
	-- upvalues: pack (copy)
	local Flag = nil
	if type(Callback) == "function" then
		Flag = true
	else
		local Flag1 = false
		
		if type(Callback) == "table" then
			local Meta = getmetatable(Callback)
			
			if Meta and type((rawget(Meta, "__call"))) == "function" then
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
	assert(Flag, string.format("Please pass a handler function to %s!", "Promise:finallyCall"))
	local PackResult, PackResult2 = pack(...)
	
	return p6:_finally(debug.traceback(nil, 2), function()
		-- upvalues: Callback (copy), PackResult2 (copy), PackResult (copy)
		return Callback(unpack(PackResult2, 1, PackResult))
	end)
end

function Module.prototype.finallyReturn(p6, ...)
	-- upvalues: pack (copy)
	local PackResult, PackResult2 = pack(...)
	
	return p6:_finally(debug.traceback(nil, 2), function()
		-- upvalues: PackResult2 (copy), PackResult (copy)
		return unpack(PackResult2, 1, PackResult)
	end)
end

function Module.prototype.done(p6, Callback)
	local Flag = true
	
	if Callback ~= nil then
		if type(Callback) == "function" then
			Flag = true
		else
			local Flag1 = false
			
			if type(Callback) == "table" then
				local Meta = getmetatable(Callback)
				
				if Meta and type((rawget(Meta, "__call"))) == "function" then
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
	end
	assert(Flag, string.format("Please pass a handler function to %s!", "Promise:done"))
	
	return p6:_finally(debug.traceback(nil, 2), Callback, true)
end

function Module.prototype.doneCall(p6, Callback, ...)
	-- upvalues: pack (copy)
	local Flag = nil
	if type(Callback) == "function" then
		Flag = true
	else
		local Flag1 = false
		
		if type(Callback) == "table" then
			local Meta = getmetatable(Callback)
			
			if Meta and type((rawget(Meta, "__call"))) == "function" then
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
	assert(Flag, string.format("Please pass a handler function to %s!", "Promise:doneCall"))
	local PackResult, PackResult2 = pack(...)
	
	return p6:_finally(debug.traceback(nil, 2), function()
		-- upvalues: Callback (copy), PackResult2 (copy), PackResult (copy)
		return Callback(unpack(PackResult2, 1, PackResult))
	end, true)
end

function Module.prototype.doneReturn(p6, ...)
	-- upvalues: pack (copy)
	local PackResult, PackResult2 = pack(...)
	
	return p6:_finally(debug.traceback(nil, 2), function()
		-- upvalues: PackResult2 (copy), PackResult (copy)
		return unpack(PackResult2, 1, PackResult)
	end, true)
end

function Module.prototype.awaitStatus(Promise)
	-- upvalues: Module (copy)
	Promise._unhandledRejection = false
	
	if Promise._status == Module.Status.Started then
		local CurrentThread = coroutine.running()
		Promise:finally(function()
			-- upvalues: CurrentThread (copy)
			task.spawn(CurrentThread)
		end)
		coroutine.yield()
	end
	if Promise._status == Module.Status.Resolved then
		return Promise._status, unpack(Promise._values, 1, Promise._valuesLength)
	elseif Promise._status == Module.Status.Rejected then
		return Promise._status, unpack(Promise._values, 1, Promise._valuesLength)
	else
		return Promise._status
	end
end

local function awaitHelper(AwaitStatusResult, ...)
	-- upvalues: Module (copy)
	return AwaitStatusResult == Module.Status.Resolved, ...
end

function Module.prototype.await(p6)
	-- upvalues: awaitHelper (copy)
	return awaitHelper(p6:awaitStatus())
end

local function expectHelper(AwaitStatusResult, ...)
	-- upvalues: Module (copy)
	if AwaitStatusResult ~= Module.Status.Resolved then
		error(if (...) == nil then "Expected Promise rejected with no value." else (...), 3)
	end
	return ...
end

function Module.prototype.expect(p6)
	-- upvalues: expectHelper (copy)
	return expectHelper(p6:awaitStatus())
end

Module.prototype.awaitValue = Module.prototype.expect

function Module.prototype._unwrap(p6)
	-- upvalues: Module (copy)
	if p6._status == Module.Status.Started then
		error("Promise has not resolved or rejected.", 2)
	end
	return p6._status == Module.Status.Resolved, unpack(p6._values, 1, p6._valuesLength)
end

function Module.prototype._resolve(p6, ...)
	-- upvalues: Module (copy), Module1 (ref), pack (copy)
	if p6._status == Module.Status.Started then
		if Module.is((...)) then
			if select("#", ...) > 1 then
				warn((string.format("When returning a Promise from andThen, extra arguments are discarded! See:\n\n%s", p6._source)))
			end
			local Promise = (...)
			local _parent = Promise:andThen(function(...)
				-- upvalues: p6 (copy)
				p6:_resolve(...)
			end, function(...)
				-- upvalues: Promise (copy), Module1 (upval), p6 (copy)
				local NewModule = if Promise._error then Module1.new({
					context = "[No stack trace available as this Promise originated from an older version of the Promise library (< v2)]",
					error = Promise._error,
					kind = Module1.Kind.ExecutionError
				}) else Promise._values[1]
				
				if Module1.isKind(NewModule, Module1.Kind.ExecutionError) then
					return p6:_reject(NewModule:extend({
						error = "This Promise was chained to a Promise that errored.",
						trace = "",
						context = string.format("The Promise at:\n\n%s\n...Rejected because it was chained to the following Promise, which encountered an error:\n", p6._source)
					}))
				else
					p6:_reject(...)
				end
			end)
			
			if _parent._status == Module.Status.Cancelled then
				p6:cancel()
				
				return
			end
			if _parent._status == Module.Status.Started then
				p6._parent = _parent
				_parent._consumers[p6] = true
			end
		else
			p6._status = Module.Status.Resolved
			local PackResult, PackResult2 = pack(...)
			p6._valuesLength = PackResult
			p6._values = PackResult2
			
			for _, Value in ipairs(p6._queuedResolve) do
				coroutine.wrap(Value)(...)
			end
			p6:_finalize()
		end
	elseif Module.is((...)) then
		(...):_consumerCancelled(p6)
	end
end

function Module.prototype._reject(p7, ...)
	-- upvalues: Module (copy), pack (copy), isEmpty (copy)
	if p7._status ~= Module.Status.Started then return end
	p7._status = Module.Status.Rejected
	local PackResult, PackResult2 = pack(...)
	p7._valuesLength = PackResult
	p7._values = PackResult2
	
	if isEmpty(p7._queuedReject) then
		local Text = tostring((...))
		coroutine.wrap(function()
			-- upvalues: Module (upval), p7 (copy), Text (copy)
			Module._timeEvent:Wait()
			
			if not p7._unhandledRejection then return end
			local Formatted = string.format("Unhandled Promise rejection:\n\n%s\n\n%s", Text, p7._source)
			
			for _, UnhandledRejectionCallback in ipairs(Module._unhandledRejectionCallbacks) do
				task.spawn(UnhandledRejectionCallback, p7, unpack(p7._values, 1, p7._valuesLength))
			end
			if not Module.TEST then
				warn(Formatted)
			end
		end)()
	else
		for _, Value in ipairs(p7._queuedReject) do
			coroutine.wrap(Value)(...)
		end
	end
	p7:_finalize()
end

local Threads = {}
local DeferredThread = nil

local function closeThreads()
	-- upvalues: DeferredThread (ref), Threads (ref)
	DeferredThread = nil
	local Threads1 = Threads
	Threads = {}
	
	for _, Value in Threads1 do
		coroutine.close(Value)
	end
end

function Module.prototype._finalize(p8)
	-- upvalues: Module (copy), Result (ref), Threads (ref), DeferredThread (ref), closeThreads (copy)
	for _, Value in ipairs(p8._queuedFinally) do
		coroutine.wrap(Value)(p8._status)
	end
	p8._queuedFinally = nil
	p8._queuedReject = nil
	p8._queuedResolve = nil
	
	if not Module.TEST then
		p8._parent = nil
		p8._consumers = nil
	end
	if Result then
		table.insert(Threads, p8._thread)
		
		if not DeferredThread then
			DeferredThread = task.defer(closeThreads)
		end
	else
		task.defer(coroutine.close, p8._thread)
	end
end

function Module.prototype.now(p9, p10)
	-- upvalues: Module (copy), Module1 (ref)
	local Traceback = debug.traceback(nil, 2)
	
	if p9._status == Module.Status.Resolved then
		return p9:_andThen(Traceback, function(...)
			return ...
		end)
	else
		return Module.reject(p10 == nil and Module1.new({
			error = "This Promise was not resolved in time for :now()",
			kind = Module1.Kind.NotResolvedInTime,
			context = ":now() was called at:\n\n" .. Traceback
		}) or p10)
	end
end

function Module.retry(Callback, p9, ...)
	-- upvalues: Module (copy)
	local Flag = nil
	if type(Callback) == "function" then
		Flag = true
	else
		local Flag1 = false
		
		if type(Callback) == "table" then
			local Meta = getmetatable(Callback)
			
			if Meta and type((rawget(Meta, "__call"))) == "function" then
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
	assert(Flag, "Parameter #1 to Promise.retry must be a function")
	assert(type(p9) == "number", "Parameter #2 to Promise.retry must be a number")
	local List = { ... }
	local Selected = select("#", ...)
	
	return Module.resolve(Callback(...)):catch(function(...)
		-- upvalues: p9 (copy), Module (upval), Callback (copy), List (copy), Selected (copy)
		if p9 > 0 then
			return Module.retry(Callback, p9 - 1, unpack(List, 1, Selected))
		else
			return Module.reject(...)
		end
	end)
end

function Module.retryWithDelay(Callback, p9, p10, ...)
	-- upvalues: Module (copy)
	local Flag = nil
	if type(Callback) == "function" then
		Flag = true
	else
		local Flag1 = false
		
		if type(Callback) == "table" then
			local Meta = getmetatable(Callback)
			
			if Meta and type((rawget(Meta, "__call"))) == "function" then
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
	assert(Flag, "Parameter #1 to Promise.retry must be a function")
	assert(type(p9) == "number", "Parameter #2 (times) to Promise.retry must be a number")
	assert(type(p10) == "number", "Parameter #3 (seconds) to Promise.retry must be a number")
	local List = { ... }
	local Selected = select("#", ...)
	
	return Module.resolve(Callback(...)):catch(function(...)
		-- upvalues: p9 (copy), Module (upval), p10 (copy), Callback (copy), List (copy), Selected (copy)
		if p9 > 0 then
			Module.delay(p10):await()
			
			return Module.retryWithDelay(Callback, p9 - 1, p10, unpack(List, 1, Selected))
		else
			return Module.reject(...)
		end
	end)
end

function Module.fromEvent(Signal, p9)
	-- upvalues: Module (copy)
	local Callback = p9 or function(): boolean
		return true
	end
	
	return Module._new(debug.traceback(nil, 2), function(Callback2, _, Callback1: (any) -> ())
		-- upvalues: Signal (copy), Callback (ref)
		local Connection = nil
		local Flag = false
		
		local function disconnect()
			-- upvalues: Connection (ref)
			Connection:Disconnect()
			Connection = nil
		end
		
		Connection = Signal:Connect(function(...)
			-- upvalues: Callback (upval), Callback2 (copy), Connection (ref), Flag (ref)
			local CallbackResult = Callback(...)
			
			if CallbackResult == true then
				Callback2(...)
				
				if Connection then
					Connection:Disconnect()
					Connection = nil
				else
					Flag = true
				end
			elseif type(CallbackResult) ~= "boolean" then
				error("Promise.fromEvent predicate should always return a boolean")
			end
		end)
		
		if Flag and Connection then
			return disconnect()
		else
			Callback1(disconnect)
		end
	end)
end

function Module.onUnhandledRejection(Value)
	-- upvalues: Module (copy)
	table.insert(Module._unhandledRejectionCallbacks, Value)
	
	return function()
		-- upvalues: Module (upval), Value (copy)
		local FoundIndex: number? = table.find(Module._unhandledRejectionCallbacks, Value)
		
		if FoundIndex then
			table.remove(Module._unhandledRejectionCallbacks, FoundIndex)
		end
	end
end

return Module