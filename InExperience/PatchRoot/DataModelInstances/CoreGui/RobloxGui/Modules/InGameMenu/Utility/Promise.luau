-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 6.0ms ]]

local function pack(...)
	return select("#", ...), { ... }
end

local function wpcallPacked(Callback, ...)
	-- upvalues: pack (copy)
	local PackResult, PackResult2 = pack(...)
	local PackResult1, PackResult2_1 = pack(xpcall(function()
		-- upvalues: Callback (copy), PackResult2 (copy), PackResult (copy)
		return Callback(unpack(PackResult2, 1, PackResult))
	end, debug.traceback))
	
	return PackResult1, PackResult2_1
end

local function createAdvancer(p1, p2, p3)
	-- upvalues: wpcallPacked (copy)
	return function(...)
		-- upvalues: wpcallPacked (upval), p1 (copy), p2 (copy), p3 (copy)
		local v1, v2 = wpcallPacked(p1, ...)
		
		if v2[1] then
			p2(unpack(v2, 2, v1))
		else
			p3(unpack(v2, 2, v1))
		end
	end
end

local function isEmpty(QueuedReject): boolean --[[ Line: 62 | Recovered 1 call inlined by the compiler ]]
	return next(QueuedReject) == nil
end

local function createSymbol(p1)
	assert(type(p1) == "string", "createSymbol requires `name` to be a string.")
	local Proxy = newproxy(true)
	
	getmetatable(Proxy).__tostring = function(): string
		-- upvalues: p1 (copy)
		return ("Symbol(%s)"):format(p1)
	end
	
	return Proxy
end

assert(true, "createSymbol requires `name` to be a string.")
local Proxy = newproxy(true)
local Str = "PromiseMarker"

getmetatable(Proxy).__tostring = function(): string
	-- upvalues: Str (copy)
	return ("Symbol(%s)"):format(Str)
end

local Module = { prototype = {} }
Module.__index = Module.prototype
local Status = {}
assert(true, "createSymbol requires `name` to be a string.")
local Proxy1 = newproxy(true)
local Str1 = "Started"

getmetatable(Proxy1).__tostring = function(): string
	-- upvalues: Str1 (copy)
	return ("Symbol(%s)"):format(Str1)
end

Status.Started = Proxy1
assert(true, "createSymbol requires `name` to be a string.")
local Proxy2 = newproxy(true)
local Str2 = "Resolved"

getmetatable(Proxy2).__tostring = function(): string
	-- upvalues: Str2 (copy)
	return ("Symbol(%s)"):format(Str2)
end

Status.Resolved = Proxy2
assert(true, "createSymbol requires `name` to be a string.")
local Proxy3 = newproxy(true)
local Str3 = "Rejected"

getmetatable(Proxy3).__tostring = function(): string
	-- upvalues: Str3 (copy)
	return ("Symbol(%s)"):format(Str3)
end

Status.Rejected = Proxy3
Module.Status = Status

function Module.new(p1)
	-- upvalues: Proxy (copy), Module (copy), wpcallPacked (copy)
	local Map = {
		_source = debug.traceback(),
		[Proxy] = true,
		_status = Module.Status.Started,
		_values = nil,
		_valuesLength = -1,
		_unhandledRejection = false,
		_queuedResolve = {},
		_queuedReject = {}
	}
	setmetatable(Map, Module)
	
	local function reject(...)
		-- upvalues: Map (copy)
		Map:_reject(...)
	end
	
	local _, WpcallPackedResult2 = wpcallPacked(p1, function(...)
		-- upvalues: Map (copy)
		Map:_resolve(...)
	end, reject)
	local WpcallPackedResultEntry = WpcallPackedResult2[2]
	
	if not WpcallPackedResult2[1] and Map._status == Module.Status.Started then
		reject(WpcallPackedResultEntry)
	end
	return Map
end

function Module.resolve(p1)
	-- upvalues: Module (copy)
	return Module.new(function(Callback: (any) -> ())
		-- upvalues: p1 (copy)
		Callback(p1)
	end)
end

function Module.reject(p1)
	-- upvalues: Module (copy)
	return Module.new(function(_, Callback: (any) -> ())
		-- upvalues: p1 (copy)
		Callback(p1)
	end)
end

function Module:all()
	-- upvalues: Module (copy)
	if type(self) ~= "table" then
		error("Please pass a list of promises to Promise.all", 2)
	end
	if #self == 0 then
		return Module.resolve({})
	end
	for i = 1, #self do
		if not Module.is(self[i]) then
			error(("Non-promise value passed into Promise.all at index #%d"):format(i), 2)
		end
	end
	return Module.new(function(Callback1, Callback)
		-- upvalues: self (copy)
		local T = {}
		local Count = 0
		
		local function resolveOne(Key, ...)
			-- upvalues: T (copy), Count (ref), self (upval), Callback1 (copy)
			T[Key] = (...)
			Count += 1
			
			if Count == #self then
				Callback1(T)
			end
		end
		
		for i = 1, #self do
			self[i]:andThen(function(...)
				-- upvalues: resolveOne (copy), i (copy)
				resolveOne(i, ...)
			end, function(...)
				-- upvalues: Callback (copy)
				Callback(...)
			end)
		end
	end)
end

function Module:is(): boolean
	-- upvalues: Proxy (copy)
	return type(self) == "table" and self[Proxy] == true
end

function Module.prototype.getStatus(p1)
	return p1._status
end

function Module.prototype.andThen(p1, p2, p3)
	-- upvalues: Module (copy), wpcallPacked (copy)
	p1._unhandledRejection = false
	
	return Module.new(function(Callback2, Callback3)
		-- upvalues: p2 (copy), wpcallPacked (upval), p3 (copy), p1 (copy), Module (upval)
		local Callback: (any) -> () = if p2 then function(...)
			-- upvalues: wpcallPacked (upval), p2 (copy), Callback2 (copy), Callback3 (copy)
			local v1, v2 = wpcallPacked(p2, ...)
			
			if v2[1] then
				Callback2(unpack(v2, 2, v1))
			else
				Callback3(unpack(v2, 2, v1))
			end
		end else Callback2
		local Callback1: (any) -> () = if p3 then function(...)
			-- upvalues: wpcallPacked (upval), p3 (copy), Callback2 (copy), Callback3 (copy)
			local v1, v2 = wpcallPacked(p3, ...)
			
			if v2[1] then
				Callback2(unpack(v2, 2, v1))
			else
				Callback3(unpack(v2, 2, v1))
			end
		end else Callback3
		
		if p1._status == Module.Status.Started then
			table.insert(p1._queuedResolve, Callback)
			table.insert(p1._queuedReject, Callback1)
			
			return
		end
		if p1._status == Module.Status.Resolved then
			Callback(unpack(p1._values, 1, p1._valuesLength))
			
			return
		end
		if p1._status == Module.Status.Rejected then
			Callback1(unpack(p1._values, 1, p1._valuesLength))
		end
	end)
end

function Module.prototype.catch(Promise, p1)
	return Promise:andThen(nil, p1)
end

function Module.prototype.await(Promise)
	-- upvalues: Module (copy), pack (copy)
	Promise._unhandledRejection = false
	
	if Promise._status == Module.Status.Started then
		local v1 = nil
		local v2 = nil
		local BindableEvent = Instance.new("BindableEvent")
		Promise:andThen(function(...)
			-- upvalues: v2 (ref), v1 (ref), pack (upval), BindableEvent (copy)
			v2, v29 = pack(...)
			BindableEvent:Fire(true)
		end, function(...)
			-- upvalues: v2 (ref), v1 (ref), pack (upval), BindableEvent (copy)
			v2, v29 = pack(...)
			BindableEvent:Fire(false)
		end)
		local WaitResult = BindableEvent.Event:Wait()
		BindableEvent:Destroy()
		
		return WaitResult, unpack(v1, 1, v2)
	elseif Promise._status == Module.Status.Resolved then
		return true, unpack(Promise._values, 1, Promise._valuesLength)
	elseif Promise._status == Module.Status.Rejected then
		return false, unpack(Promise._values, 1, Promise._valuesLength)
	else
		error("Promise had an invalid status.")
	end
end

function Module.prototype._unwrap(p1)
	-- upvalues: Module (copy)
	if p1._status == Module.Status.Started then
		error("Promise has not resolved or rejected.", 2)
	end
	return p1._status == Module.Status.Resolved, unpack(p1._values, 1, p1._valuesLength)
end

function Module.prototype._resolve(p1, ...)
	-- upvalues: Module (copy), pack (copy)
	if p1._status ~= Module.Status.Started then return end
	if Module.is((...)) then
		if select("#", ...) > 1 then
			warn((("When returning a Promise from andThen, extra arguments are discarded! See:\n\n%s"):format(p1._source)))
		end;
		(...):andThen(function(...)
			-- upvalues: p1 (copy)
			p1:_resolve(...)
		end, function(...)
			-- upvalues: p1 (copy)
			p1:_reject(...)
		end)
	else
		p1._status = Module.Status.Resolved
		local PackResult, PackResult2 = pack(...)
		p1._valuesLength = PackResult
		p1._values = PackResult2
		
		for _, Value in ipairs(p1._queuedResolve) do
			Value(...)
		end
	end
end

function Module.prototype._reject(p2, ...)
	-- upvalues: Module (copy), pack (copy), isEmpty (copy)
	if p2._status ~= Module.Status.Started then return end
	p2._status = Module.Status.Rejected
	local PackResult, PackResult2 = pack(...)
	p2._valuesLength = PackResult
	p2._values = PackResult2
	
	if isEmpty(p2._queuedReject) then
		p2._unhandledRejection = true
		local Text = tostring((...))
		spawn(function()
			-- upvalues: p2 (copy), Text (copy)
			if p2._unhandledRejection then
				warn((("Unhandled promise rejection:\n\n%s\n\n%s"):format(Text, p2._source)))
			end
		end)
		
		return
	end
	for _, Value in ipairs(p2._queuedReject) do
		Value(...)
	end
end

return Module