-- [[ lunaux-decompiler.dev | v1.4.9 | discord.gg/2mJUD4XDDT ]]
-- [[ Luau version 14 | Types version 3 | took 4.9ms ]]

local Parent = script.Parent.Parent.Parent.Parent
local LuauPolyfillModule = require(Parent.LuauPolyfill)
local Boolean = LuauPolyfillModule.Boolean
local Set = LuauPolyfillModule.Set
local Array = LuauPolyfillModule.Array
local Error = LuauPolyfillModule.Error
local PromiseModule = require(Parent.Promise)
local Sub = {}
local Observable = require(script.Parent.Observable).Observable
local IterateObserversSafelyFunction = require(script.Parent.iteration).iterateObserversSafely
local FixObservableSubclassFunction: (any) -> () = require(script.Parent.subclassing).fixObservableSubclass

local function isPromiseLike(Promise): boolean --[[ Line: 50 | Recovered 2 calls inlined by the compiler ]]
	-- upvalues: Boolean (copy)
	return Boolean.toJSBoolean(Promise) and typeof(Promise.andThen) == "function"
end

local Meta = setmetatable({}, { __index = Observable })
Meta.__index = Meta

function Meta.new(Promise)
	-- upvalues: Observable (copy), Meta (copy), Set (copy), Sub (copy), PromiseModule (copy), IterateObserversSafelyFunction (copy), Boolean (copy), isPromiseLike (copy)
	local v1 = nil
	v1 = setmetatable(Observable.new(function(p1)
		-- upvalues: v1 (ref)
		v1:addObserver(p1)
		
		return function()
			-- upvalues: v1 (upval), p1 (copy)
			return v1:removeObserver(p1)
		end
	end), Meta)
	v1.observers = Set.new()
	v1.sub = Sub
	v1.source = {}
	v1.latest = nil
	v1.addCount = 0
	v1.promise = PromiseModule.new(function(Callback, Callback1)
		-- upvalues: v1 (ref)
		function v1:resolve(...)
			-- upvalues: Callback (copy)
			Callback(...)
		end
		
		function v1:reject(...)
			-- upvalues: Callback1 (copy)
			Callback1(...)
		end
	end)
	v1.handlers = {
		next = function(_, p1)
			-- upvalues: v1 (ref), IterateObserversSafelyFunction (upval)
			if v1.sub ~= nil then
				v1.latest = { "next", p1 }
				IterateObserversSafelyFunction(v1.observers, "next", p1)
			end
		end,
		error = function(_, p1)
			-- upvalues: v1 (ref), Boolean (upval), PromiseModule (upval), IterateObserversSafelyFunction (upval)
			local Sub = v1.sub
			
			if Sub ~= nil then
				if Boolean.toJSBoolean(Sub) then
					PromiseModule.delay(0):andThen(function()
						-- upvalues: Sub (copy)
						return Sub:unsubscribe()
					end)
				end
				v1.sub = nil
				v1.latest = { "error", p1 }
				v1:reject(p1)
				IterateObserversSafelyFunction(v1.observers, "error", p1)
			end
		end,
		complete = function(_)
			-- upvalues: v1 (ref), Boolean (upval), IterateObserversSafelyFunction (upval), isPromiseLike (upval)
			if v1.sub ~= nil then
				local Removed = table.remove(v1.sources, 1)
				
				if not Boolean.toJSBoolean(Removed) then
					v1.sub = nil
					
					if v1.latest == nil or v1.latest[1] ~= "next" then
						v1:resolve()
					else
						v1:resolve(v1.latest[2])
					end
					IterateObserversSafelyFunction(v1.observers, "complete")
				elseif isPromiseLike(Removed) then
					Removed:andThen(function(Result)
						-- upvalues: v1 (upval)
						v1.sub = Result:subscribe(v1.handlers)
					end)
				else
					v1.sub = Removed:subscribe(v1.handlers)
				end
			end
		end
	}
	
	function v1:cancel(p1)
		-- upvalues: v1 (ref)
		v1:reject(p1)
		v1.sources = {}
		v1.handlers:complete()
	end
	
	v1.promise:catch(function() end)
	
	if typeof(Promise) == "function" then
		Promise = { Observable.new(Promise) }
	end
	if isPromiseLike(Promise) then
		Promise:andThen(function(Result)
			-- upvalues: v1 (ref)
			v1:start(Result)
		end, function(...)
			-- upvalues: v1 (ref)
			v1.handlers:error(...)
		end)
	else
		v1:start(Promise)
	end
	return v1
end

function Meta:start(Promise)
	-- upvalues: Sub (copy), Array (copy)
	if self.sub == Sub then
		self.sources = Array.from(Promise)
		self.handlers:complete()
	end
end

function Meta:deliverLastMessage(p1)
	-- upvalues: Boolean (copy)
	if Boolean.toJSBoolean(self.latest) then
		local LatestEntry = self.latest[1]
		local Callback: (any, any) -> () = p1[LatestEntry]
		
		if Boolean.toJSBoolean(Callback) then
			Callback(p1, self.latest[2])
		end
		if self.sub == nil and LatestEntry == "next" and p1.complete ~= nil then
			p1.complete(p1)
		end
	end
end

function Meta:addObserver(p1)
	if not self.observers:has(p1) then
		self:deliverLastMessage(p1)
		self.observers:add(p1)
		self.addCount += 1
	end
end

function Meta:removeObserver(p1, p2)
	-- upvalues: Error (copy)
	if self.observers:delete(p1) then
		self.addCount -= 1
		
		if self.addCount < 1 and not p2 then
			self.handlers:error(Error.new("Observable cancelled prematurely"))
		end
	end
end

function Meta:cleanup(Callback)
	local Flag = false
	local v1 = nil
	
	local function once()
		-- upvalues: Flag (ref), self (copy), v1 (ref), Callback (copy)
		if not Flag then
			Flag = true
			self.observers:delete(v1)
			Callback()
		end
	end
	
	v1 = { next = once, error = once, complete = once }
	local AddCount = self.addCount
	self:addObserver(v1)
	self.addCount = AddCount
end

function Meta.of(...)
	-- upvalues: Observable (copy), Meta (copy)
	return Observable.of(Meta, ...)
end

function Meta.from(...)
	-- upvalues: Observable (copy), Meta (copy)
	return Observable.from(Meta, ...)
end

local Module = { Concast = Meta }
FixObservableSubclassFunction(Meta)

return Module